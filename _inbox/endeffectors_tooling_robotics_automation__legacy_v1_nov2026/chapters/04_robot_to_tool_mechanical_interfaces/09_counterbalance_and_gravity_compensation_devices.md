## Counterbalance and Gravity Compensation Devices


### Purpose and Scope

A robot arm, a vertical axis or a pivoting tool must carry the weight of the end-effector (the tool at the end of the arm) and its payload in every pose. **Counterbalance and gravity compensation devices** cancel all or part of that static load with a separate energy source or mass, so the drive only supplies the dynamic and process loads. Common implementations are counterweights, springs, gas springs, pneumatic cylinders and software feedforward.

This reference covers:

- Why compensation is used and where it sits in a robot system.
- The physics of gravity loads and static balancing.
- Passive and active device families, with design equations.
- Application at the robot-to-tool interface: tool-mass allowances, constant-force tool modules, vertical axes and hand-guided tools.
- Sizing procedures, three worked examples and a calculator script.
- Dynamics, tool-change integration, safety, failure modes and maintenance.

> Numbers in this reference are representative. Force ratings, friction, temperature coefficients, life and response vary by manufacturer, model, orientation and duty cycle. Size against vendor datasheets and validate on the real machine.

### Why Compensate Gravity

| Benefit | Mechanism |
| --- | --- |
| Smaller motors, gearheads and brakes | The drive no longer provides the static holding torque or force, only inertial and process loads. |
| Lower heat and energy use | Winding loss scales with the square of torque, so removing a large static component cuts holding losses sharply. |
| Higher usable payload or reach | A balanced joint can carry heavier tools within the same drive rating. |
| Smoother force control | A tool-mounted compensator makes contact force independent of tool weight and orientation. |
| Easier hand guiding and ergonomics | The tool feels nearly weightless to the operator. |
| Energy recovery on vertical cycles | A spring or pressurized gas stores energy on the downstroke and returns it on the upstroke. |
| Reduced brake wear | The brake holds a small residual load instead of the full weight. |

**Trade-offs:**

- Added mass, volume and complexity.
- Dependence on a known, stable load. A different tool mass or center of gravity (CoG) leaves a residual error.
- Stored energy that can cause unexpected motion when the load is removed.
- Maintenance items: gas leakage, spring fatigue, rope wear, regulator drift.
- Altered dynamics: friction, added inertia or added compliance.

### Terminology

| Term | Meaning |
| --- | --- |
| **Gravity compensation** | Any method that cancels some or all of the gravity-induced joint torque or axis force. |
| **Counterbalance** | Compensation that uses a passive mass, spring, gas or air device. |
| **Static balance** | The gravity torque is cancelled in every pose in the range, so the total potential energy is constant. |
| **Residual torque (or force)** | The gravity load that remains after compensation. |
| **Zero-free-length spring** | A spring whose force is proportional to its total length, $F = kL$. It enables exact balancing of a pivoting link. |
| **Constant-force spring** | A pre-stressed strip spring that delivers nearly constant force over its travel. |
| **Spring balancer** | A cable-drum device with a spiral spring that supports a hanging tool, usually with near-constant force. |
| **Gas spring** | A sealed cylinder of pressurized nitrogen acting on a piston rod, producing a force with a mild rise over stroke. |
| **Tool center point (TCP)** | The reference point at the working end of the tool. |
| **Tool changer** | A master/tool coupling that lets a robot swap end-effectors automatically. |
| **Force/torque (F/T) sensor** | A multi-axis load cell, commonly mounted between the flange and the tool. |
| **Hand guiding** | An operator physically moves the robot by pushing on the arm or tool. |
| **Load data (payload parameters)** | Mass, CoG and inertia of the tool and workpiece, entered in the robot controller. |
| **Flange (ISO 9409-1)** | The standardized mechanical interface at the end of the robot arm. |

### Where Compensation Is Applied

| Level | Example | Interaction with the tool interface |
| --- | --- | --- |
| **Robot structure** | Gas-spring or hydropneumatic balancer on a large articulated robot's shoulder or elbow axis | Tools must stay within the manufacturer's load diagram. A balancer is tuned for a payload range. |
| **Tool-side module** | Pneumatic constant-force or compliance unit between the flange and a sanding, deburring or polishing tool | Contact force is set independently of tool weight and orientation. |
| **Linear vertical axis** | Cartesian, gantry or SCARA Z-axis with counterweight, constant-force spring or pneumatic balance cylinder | The end-effector rides on the balanced carriage. |
| **Rotating or tilting head** | Counterweight or spring on a flip unit or swing arm carrying a gripper | Reduces the torque and brake size of the rotary module. |
| **Support equipment** | Spring balancer or articulated tool-support arm, lift-assisted tool stand | Supports heavy grippers during manual handling and tool changes. |
| **Software** | Model-based gravity feedforward in the robot or drive controller | Depends on correct load data for each tool. |

### Physics of Gravity Loads

#### Rotary Joint

For a link of mass $m$ with CoG at distance $l$ from the pivot, and angle $\theta$ measured from the horizontal, the gravity torque about a horizontal pivot axis is:

$$\tau_g = m g l \cos\theta$$

For a multi-link arm with joint coordinates $\mathbf{q}$, link mass $m_i$ and linear velocity Jacobian $J_{v,i}(\mathbf{q})$ at each CoG, the holding torque vector is:

$$\boldsymbol{\tau}_g(\mathbf{q}) = -\sum_i m_i\,J_{v,i}(\mathbf{q})^{T}\,\mathbf{g}_w \qquad \mathbf{g}_w = \begin{bmatrix}0\\0\\-g\end{bmatrix}$$

A tool at the flange adds a term with $m_t$ and the Jacobian at the tool CoG. Changing the tool mass or CoG offset changes every joint's gravity torque.

#### Linear Axis

A vertical axis carrying mass $m$ needs a holding force:

$$F_g = m g$$

If the axis also accelerates upward at $a$, the drive needs $m(g + a)$.

#### Tool Axis at an Angle

If a tool's compliance axis makes angle $\alpha$ with the downward vertical, the weight component along the axis is:

$$F_{w,axis} = m g \cos\alpha$$

This component helps push the tool toward the work at $\alpha = 0^\circ$ and opposes it at $\alpha = 180^\circ$. Orientation-dependent weight is why constant-force tools need compensation.

#### Static Balancing by Potential Energy

A system is statically balanced when gravitational potential energy $V_g$ plus compensator energy $V_c$ is constant over the working range:

$$V_g(\mathbf{q}) + V_c(\mathbf{q}) = \text{const}$$

Differentiating gives $\boldsymbol{\tau}_c = -\boldsymbol{\tau}_g$ for every pose. A balanced system is in neutral equilibrium: any pose is an equilibrium, so small disturbances or friction decide where it rests. This is good for hand guiding but means a brake or servo hold is still needed for processing.

#### Mass Error Sensitivity

If the real mass differs from the design mass by $\Delta m$, the residual torque at $\theta$ is:

$$\tau_{res} = \Delta m\,g\,l\cos\theta$$

#### Static Balance Is Not Dynamic Balance

Balancing cancels the weight only. Inertia torque $J\alpha$ and friction remain, and some compensators add inertia (counterweights) or compliance (gas, air).

### Passive Device Families

| Device | Force profile | Added moving mass | Adjustability | Failure behavior | Typical use |
| --- | --- | --- | --- | --- | --- |
| **Counterweight** | Exactly constant (linear axis) | High, roughly doubles the accelerated mass | Add or remove weights | Always acts, holds without power | Large Z axes, fixed loads |
| **Coil spring (extension or compression)** | Linear in length: $F_0 + kx$ | Low to moderate | Preload screw, spring choice | Fatigue break drops the load | Pivoting links with linkage geometry |
| **Zero-free-length spring** | $F = kL$ | Low to moderate | Anchor position, spring rate | As above | Exact balancing of a pivoting arm |
| **Constant-force spring** | Nearly constant over travel | Low | Choose or combine strips | Strip fatigue | Light Z axes, tool balancers |
| **Spring balancer (drum and cable)** | Near constant | Low | Preload by winding the spring | Cable wear, spring fatigue | Hanging tools, tool arms |
| **Gas spring** | Mild rise over stroke | Low | Fixed charge, limited field adjustment | Leakage reduces force over time | Robot shoulder balancers, tool arms |
| **Regulated pneumatic cylinder** | Constant at constant pressure | Low | Excellent, set by pressure | Falls on loss of air unless locked | Z axes, constant-force modules |
| **Hydropneumatic balancer** | Gas-spring-like, hydraulic piston | Moderate | Charge pressure | Seal or charge loss | Heavy robot arms |
| **Software feedforward** | Model of $\boldsymbol{\tau}_g(\mathbf{q})$ | None | Excellent, via load data | Torque lost with power | Collaborative robots, light tools |

#### Counterweights

**Rotary link.** A counterweight $m_c$ at distance $r_c$ on the opposite side of the pivot cancels the gravity moment of a link of mass $m$ with CoG at $l$:

$$m_c\,r_c = m\,l$$

The combined CoG sits at the pivot, so the static torque is zero in every orientation. Penalties:

- Pivot inertia becomes $J = J_0 + m_c r_c^2$.
- The pivot bearing carries $(m + m_c)g$.
- The robot sees a heavier, bulkier payload.

**Linear axis.** A counterweight on a rope or chain over a pulley with $m_c = m$ gives zero static force. The drive accelerates both masses, so the effective accelerated mass is $(m + m_c)$.

#### Helical Springs and Zero-Free-Length Springs

A helical spring with shear modulus $G$, wire diameter $d$, mean coil diameter $D$ and $N_a$ active coils has rate:

$$k = \frac{G\,d^4}{8\,D^3\,N_a}$$

Stored energy is $U = \tfrac{1}{2}kx^2$. Fatigue life depends on shear stress range, wire quality and surface condition, so use the vendor's or the spring standard's method (for example the EN 13906 series) for stress and life checks.

**Zero-free-length balancing of a pivoting link.** Consider a link pivoting at $O$ with mass $m$ at CoG distance $l$, and angle $\theta$ above horizontal. A zero-free-length spring runs from an anchor on the base, a distance $a$ directly above the pivot, to a point on the link a distance $b$ from the pivot. The spring length is:

$$L^2 = a^2 + b^2 - 2ab\sin\theta$$

The spring potential is $V_s = \tfrac{1}{2}kL^2$ and the gravity potential is $V_g = m g l \sin\theta$. Adding them:

$$V = \tfrac{1}{2}k(a^2+b^2) + \left(m g l - k a b\right)\sin\theta$$

The pose-dependent term vanishes when:

$$k\,a\,b = m\,g\,l$$

and the arm is statically balanced at every angle.

**Real springs have free length.** A real spring has force $F = k(L - L_0)$. Its torque about the pivot is:

$$\tau_s = k\,(L - L_0)\,\frac{a\,b\cos\theta}{L}$$

The residual gravity torque is:

$$\tau_{res} = \left(m g l - k a b\right)\cos\theta + \frac{k\,a\,b\,L_0}{L}\cos\theta$$

With $k a b = m g l$ the residual is the fraction $L_0/L$ of the gravity torque. It is small when the spring is long relative to its free length and grows as the spring shortens. Practical ways to approximate a zero-free-length spring:

- Use an extension spring wound with initial tension $F_0 \approx k L_c$ ($L_c$ = closed body length), so $F \approx kL$ over the working range.
- Route the spring through a cable and pulley so its elongation equals the distance $L$ between attachment points.
- Increase $k a b$ slightly above $m g l$ to center the residual error (shown in the worked example).

#### Constant-Force Springs and Spring Balancers

A constant-force spring is a pre-stressed strip that coils on a drum. Its pull is nearly independent of extension over most of its travel, apart from end effects. Force is set by strip width, thickness and natural coil radius, so take values from the vendor's tables. A **spring balancer** uses a spiral spring and a cable drum, sometimes with a shaped cam, to keep tension near constant while the cable pays out. These suit light vertical tool supports because they add little moving mass and need no air supply.

#### Gas Springs

A nitrogen gas spring produces force $F = p\,A_r$ at the rod, where $p$ is the internal gauge pressure and $A_r$ the rod cross-section (a first-order relation that ignores friction). Compressing the rod by stroke $x$ reduces the gas volume from $V_1$ to $V_1 - A_r x$. For slow (isothermal) compression, force rises with stroke as:

$$\frac{F_2}{F_1} = \frac{V_1}{V_1 - A_r S}$$

Vendors specify a progression ratio $F_2/F_1$ over the full stroke, commonly in the range of roughly 1.2 to 1.5 (vendor-dependent). The effective rate is:

$$k_g \approx \frac{F_2 - F_1}{S}$$

With constant gas volume, force is proportional to absolute temperature, so near room temperature it changes by about 0.3% per kelvin. This follows from the ideal-gas relation, and vendor datasheets give their own coefficients. Other points:

- Seal friction causes breakaway force and hysteresis.
- Mounting with the rod pointing down is commonly recommended so the seals stay lubricated.
- Never heat, drill or open a gas spring.
- Leakage slowly reduces force over the service life.

#### Pneumatic Balance Cylinders and Air Springs

A regulated pneumatic cylinder produces force from gauge pressure $p_g$ acting on piston area $A$:

$$F = p_g\,A$$

A double-acting cylinder gives $F = p_1 A_1 - p_2 A_2$. Because air is compressible, the cylinder plus any connected reservoir acts as an air spring. For total gas volume $V$, absolute pressure $p_{abs}$ and polytropic exponent $n$ (about 1.0 for slow, isothermal motion and up to about 1.4 for fast, adiabatic motion):

$$k_{air} = \frac{n\,p_{abs}\,A^2}{V}$$

A larger reservoir lowers $k_{air}$ and flattens the force-versus-stroke curve. A precision relieving regulator can hold pressure nearly constant, but regulators have deadband and finite response, so [Inference] the compensation bandwidth is limited by regulator and line dynamics. Low-friction cylinders (for example glass-barrel or diaphragm types) reduce hysteresis. The great advantage of pneumatics is adjustability: changing pressure changes the compensated load instantly, which suits tool changes.

#### Hydropneumatic Balancers

A hydropneumatic balancer uses a hydraulic piston acting on a gas-charged accumulator. It behaves like a gas spring with large force capacity and is used on heavy robot arms.

#### Other Methods

- **Parallelogram linkages** keep a spring or weight at a fixed orientation while the tool moves, and are used in tool support arms and zero-gravity arms.
- **Cable-pulley arrangements** convert a spring or weight force into a pose-dependent torque curve.
- **Magnetic springs** (permanent-magnet arrangements) are niche, mainly where non-contact or low-friction compensation is needed.

### Active and Semi-Active Compensation

#### Model-Based Software Compensation

The controller computes $\boldsymbol{\tau}_g(\mathbf{q}, m_t, \mathbf{c}_t)$ from the robot's kinematic and mass model plus tool load data, and adds it as feedforward torque. It is how collaborative robots achieve hand guiding and "weightless" teaching. If the entered mass or CoG is wrong, the arm drifts or feels heavy in one direction. It does not add mechanical capacity, so peak torque limits still apply.

#### Load Identification with an F/T Sensor

A sensor between the flange and the tool can identify mass and CoG. At orientation $i$, let $\mathbf{g}_{s,i} = R_i^T\mathbf{g}_w$ be the gravity vector expressed in the sensor frame. The sensor reads:

$$\mathbf{f}_i = \mathbf{f}_0 + m\,\mathbf{g}_{s,i}$$



$$\boldsymbol{\tau}_i = \boldsymbol{\tau}_0 + \mathbf{p}\times\mathbf{g}_{s,i} \qquad \mathbf{p} = m\,\mathbf{c}$$

where $\mathbf{f}_0$ and $\boldsymbol{\tau}_0$ are sensor biases and $\mathbf{c}$ is the tool CoG. These equations are linear in the unknowns $(\mathbf{f}_0, \boldsymbol{\tau}_0, m, \mathbf{p})$, so a least-squares fit over several well-separated tool orientations gives $m$ and $\mathbf{c} = \mathbf{p}/m$. Gravity directions must be sufficiently diverse for the problem to be well conditioned.

#### Pressure-Scheduled Pneumatic Compensation

A proportional pressure regulator sets cylinder pressure from a recipe: tool mass, tool orientation (from the robot pose or an inclinometer) and the desired contact force. This keeps constant-force tools accurate as the robot reorients them.

#### Active Force-Controlled Flanges

Some tool-side modules combine a pneumatic actuator, a position sensor and an orientation sensor to hold a commanded contact force while the arm moves. Treat them as compliance devices with built-in gravity compensation.

### Applications at the Robot-to-Tool Interface

#### Robot Shoulder and Elbow Balancers

Many large articulated robots include a gas-spring or hydropneumatic balancer on the shoulder axis to offset the arm and payload weight. It is tuned for a payload range, so heavier or farther-offset tools than the load diagram permits overload the gearbox and brake even if the arm appears to hold.

#### Constant-Force and Compliance Tool Modules

A tool module that presses a sanding, deburring or polishing head against a surface must produce a contact force $F_{set}$ regardless of orientation. For a cylinder pushing the tool toward the work along an axis at angle $\alpha$ from the downward vertical, with tool mass $m$, the required cylinder force is:

$$F_{cyl} = F_{set} - m g\cos\alpha$$

and the required gauge pressure is:

$$p_g = \frac{F_{cyl}}{A}$$

If $F_{cyl}$ is negative, the cylinder must pull back against the weight, which needs a double-acting cylinder or an opposing chamber. Seal friction $F_f$ makes the delivered force vary by about $\pm F_f$ around the target.

#### Vertical Axes in Cartesian, Gantry and SCARA Systems

Vertical ball-screw axes commonly use a holding brake. Heavier or faster axes may add a counterweight, pneumatic balance cylinder, gas spring or constant-force spring to cut motor size and holding losses. Compensation does not replace the brake. Balanced axes still need fall protection if the balance device can fail.

#### Hand-Guided and Collaborative Tools

For hand guiding, accurate gravity compensation makes the tool float. Both the mass and the CoG must be correct. A heavy or off-center tool with wrong load data pulls the arm toward its heavy side.

#### Rotating Tools and Dynamic Balance

A spinning tool (grinding wheel, spindle, rotating gripper head) needs mass balancing of the rotor, which is a different task from static gravity compensation. Permissible residual specific unbalance follows from the balance quality grade $G$ (for example G6.3 or G2.5, per ISO 21940-11):

$$e_{per} = \frac{G}{\omega} \qquad U_{per} = e_{per}\,m_{rotor}$$

where $\omega = 2\pi n/60$ is the angular speed in rad/s, $G$ is in mm/s, and $e_{per}$ is in mm.

#### Tool Support Arms and Lift-Assisted Stands

Spring- or air-balanced support arms and lift-assisted tool stands let operators handle heavy grippers during mounting and tool changes. The balance must match the specific tool mass.

#### Interaction with Tool Changers

A tool changer lets the robot carry tools of different mass and CoG, and every compensator tuned to one tool is wrong for another:

- Software compensation: switch load data per tool.
- Pneumatic compensation: load a pressure recipe per tool.
- Springs, gas springs and counterweights: compensate only the permanent mass (arm and master plate) and leave the variable tool mass to the drive, or use an adjustable preload per tool.

### Selection Workflow

```mermaid
flowchart TD
    A["Define load: mass range, CoG, orientations, travel, cycle"] --> B{"Rotary joint or linear axis?"}
    B -->|Rotary| C{"Load constant across tool changes?"}
    B -->|Linear| D{"Dynamics critical, high acceleration?"}
    C -->|Yes| E["Spring or gas spring with linkage tuned to the torque curve"]
    C -->|No| F["Adjustable preload, pneumatic pressure recipe, or software compensation"]
    D -->|Yes| G["Constant-force spring, pneumatic balancer, or gas spring with low added mass"]
    D -->|No| H["Counterweight with pulley or chain"]
    E --> I{"Fall on loss of power or air acceptable?"}
    F --> I
    G --> I
    H --> I
    I -->|No| J["Add brake, mechanical lock, or fail-safe cylinder lock"]
    I -->|Yes| K["Document residual risk in the risk assessment"]
    J --> L["Verify residual torque, unload behavior, and robot load limits"]
    K --> L
```

### Design and Sizing Procedure

1. **Define the load envelope.** Minimum and maximum tool mass, CoG offsets, all orientations and the full motion range.
2. **Compute the gravity load** $\tau_g(\theta)$ or $F_g$ over the range, including the permanent mass of arm, plate and fixtures.
3. **Choose the compensation type** from the selection workflow: adjustability, dynamics, failure behavior and available space.
4. **Design the balance.** For a rotary link, choose $a$, $b$ and $k$ so that $kab \approx mgl$. For a linear axis, set the compensator force equal to $mg$.
5. **Compute residual torque or force** over the whole range, including free-length effects, friction and mass uncertainty.
6. **Size the drive for the residual plus dynamics.** Combine residual, inertial, friction and process loads. Check the RMS torque against continuous ratings and the peak against peak ratings:

$$T_{rms} = \sqrt{\frac{\sum_i T_i^2\,t_i}{\sum_i t_i}}$$

7. **Check the added inertia and mass** (counterweights, compensator mass) against the robot or axis limits.
8. **Plan for the unloaded case.** Compute the upward acceleration if the tool is removed (see Safety).
9. **Specify safety features:** brake, lock, stops, pressure-loss behavior and guarding.
10. **Define tool-change recipes** and verification steps.

### Worked Example 1: Spring Balancing a Pivoting Tool Arm

**Requirements**

| Item | Value |
| --- | --- |
| Arm and tool mass at CoG | 12 kg |
| CoG distance from pivot | $l = 0.45$ m |
| Anchor height above pivot | $a = 0.20$ m |
| Attachment distance on link | $b = 0.30$ m |
| Working range | $-30^\circ$ to $+60^\circ$ from horizontal |

**Zero-free-length design**

$$k = \frac{m g l}{a b} = \frac{12 \times 9.81 \times 0.45}{0.20 \times 0.30} \approx 883\ \text{N/m}$$

The spring length runs from about 0.436 m at $-30^\circ$ to about 0.161 m at $+60^\circ$. The peak spring force is about 385 N at $-30^\circ$. The gravity torque is $mgl\cos\theta$, from 52.97 N·m at $0^\circ$ down to 26.49 N·m at $60^\circ$, and an ideal zero-free-length spring cancels it fully.

**Effect of a non-zero free length.** (svg_diagram) plots gravity torque against the spring torque of a real spring with $L_0 = 0.05$ m.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" width="760" height="440" role="img" aria-labelledby="gcTitle gcDesc">
<title id="gcTitle">Spring Balance Geometry for a Pivoting Tool Arm (svg_diagram)</title>
<desc id="gcDesc">Side view of a link pivoting at O with mass at its center of gravity, and a spring from an anchor above the pivot to an attachment point on the link.</desc>
<rect x="0" y="0" width="760" height="440" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Spring Balance Geometry for a Pivoting Tool Arm (svg_diagram)</text>
<rect x="200" y="300" width="120" height="30" fill="#d9d9d9" stroke="#444444" stroke-width="1.5" />
<line x1="260" y1="300" x2="260" y2="200" stroke="#888888" stroke-width="4" />
<line x1="260" y1="300" x2="450" y2="300" stroke="#888888" stroke-width="1" stroke-dasharray="6 4" />
<line x1="260" y1="300" x2="520" y2="150" stroke="#1f4e79" stroke-width="8" />
<line x1="260" y1="200" x2="390" y2="225" stroke="#0b8043" stroke-width="3" />
<circle cx="260" cy="200" r="6" fill="#b45f06" />
<circle cx="390" cy="225" r="5" fill="#0b8043" />
<circle cx="260" cy="300" r="8" fill="#444444" />
<circle cx="455" cy="187" r="14" fill="#fce5cd" stroke="#b45f06" stroke-width="1.5" />
<line x1="455" y1="203" x2="455" y2="270" stroke="#333333" stroke-width="2" marker-end="url(#gcArr)" />
<path d="M 320 300 A 60 60 0 0 0 312 270" fill="none" stroke="#333333" stroke-width="1.5" />
<text x="225" y="345" font-family="Arial, sans-serif" font-size="12" fill="#111111">O (pivot)</text>
<text x="195" y="195" font-family="Arial, sans-serif" font-size="12" fill="#111111">A (anchor)</text>
<text x="372" y="255" font-family="Arial, sans-serif" font-size="12" fill="#111111">P (attachment)</text>
<text x="465" y="270" font-family="Arial, sans-serif" font-size="12" fill="#111111">m g (at CoG)</text>
<text x="330" y="288" font-family="Arial, sans-serif" font-size="12" fill="#111111">θ</text>
<text x="240" y="255" font-family="Arial, sans-serif" font-size="12" fill="#111111">a</text>
<text x="305" y="278" font-family="Arial, sans-serif" font-size="12" fill="#111111">b</text>
<text x="395" y="188" font-family="Arial, sans-serif" font-size="12" fill="#111111">l</text>
<text x="320" y="200" font-family="Arial, sans-serif" font-size="12" fill="#111111">L (spring length)</text>
<text x="530" y="150" font-family="Arial, sans-serif" font-size="12" fill="#1f4e79">Link with tool</text>
<text x="40" y="385" font-family="Arial, sans-serif" font-size="13" fill="#111111">Balance condition: k a b = m g l (zero-free-length spring, anchor directly above pivot)</text>
<text x="40" y="405" font-family="Arial, sans-serif" font-size="13" fill="#111111">Spring length: L^2 = a^2 + b^2 - 2 a b sin(θ)</text>
<text x="40" y="425" font-family="Arial, sans-serif" font-size="13" fill="#111111">Residual with free length L0: (m g l - k a b + k a b L0 / L) cos(θ)</text>
</svg>
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" role="img" aria-labelledby="gtTitle gtDesc">
<title id="gtTitle">Gravity Torque vs Spring Torque with Free Length (svg_diagram)</title>
<desc id="gtDesc">Line chart of gravity torque and the torque of a real spring with a 0.05 m free length versus arm angle from minus 30 to plus 60 degrees, showing the residual gap.</desc>
<rect x="0" y="0" width="760" height="420" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Gravity Torque vs Spring Torque with Free Length (svg_diagram)</text>
<line x1="80" y1="340" x2="680" y2="340" stroke="#333333" stroke-width="1.5" />
<line x1="80" y1="60" x2="80" y2="340" stroke="#333333" stroke-width="1.5" />
<line x1="75" y1="246.7" x2="680" y2="246.7" stroke="#dddddd" stroke-width="1" />
<line x1="75" y1="153.3" x2="680" y2="153.3" stroke="#dddddd" stroke-width="1" />
<line x1="75" y1="60" x2="680" y2="60" stroke="#dddddd" stroke-width="1" />
<text x="68" y="344" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111111">0</text>
<text x="68" y="250" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111111">20</text>
<text x="68" y="157" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111111">40</text>
<text x="68" y="64" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111111">60</text>
<text x="80" y="358" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">-30</text>
<text x="280" y="358" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">0</text>
<text x="480" y="358" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">30</text>
<text x="680" y="358" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">60</text>
<text x="380" y="382" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Arm angle from horizontal, θ (deg)</text>
<text transform="rotate(-90 28 200)" x="28" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Torque (N·m)</text>
<polyline points="80,125.9 180,101.2 280,92.8 380,101.2 480,125.9 580,165.2 680,216.4" fill="none" stroke="#1155cc" stroke-width="3" />
<polyline points="80,150.5 180,131.0 280,127.1 380,139.2 480,166.4 580,206.3 680,254.7" fill="none" stroke="#e69138" stroke-width="3" />
<line x1="280" y1="92.8" x2="280" y2="127.1" stroke="#cc0000" stroke-width="2" stroke-dasharray="4 3" />
<text x="290" y="114" font-family="Arial, sans-serif" font-size="11" fill="#cc0000">residual 7.35 N·m</text>
<line x1="690" y1="216.4" x2="690" y2="254.7" stroke="#cc0000" stroke-width="2" stroke-dasharray="4 3" />
<text x="696" y="239" font-family="Arial, sans-serif" font-size="11" fill="#cc0000">8.20</text>
<line x1="100" y1="402" x2="130" y2="402" stroke="#1155cc" stroke-width="3" />
<text x="136" y="406" font-family="Arial, sans-serif" font-size="12" fill="#111111">Gravity torque (equals ideal zero-free-length spring)</text>
<line x1="440" y1="402" x2="470" y2="402" stroke="#e69138" stroke-width="3" />
<text x="476" y="406" font-family="Arial, sans-serif" font-size="12" fill="#111111">Real spring, L0 = 0.05 m</text>
</svg>

Residual torque and percentage of gravity torque for the real spring:

| $\theta$ | $L$ (m) | Gravity torque (N·m) | Residual (N·m) | Residual / gravity |
| --- | --- | --- | --- | --- |
| $-30^\circ$ | 0.436 | 45.88 | 5.26 | 11.5% |
| $0^\circ$ | 0.361 | 52.97 | 7.35 | 13.9% |
| $+30^\circ$ | 0.265 | 45.88 | 8.67 | 18.9% |
| $+60^\circ$ | 0.161 | 26.49 | 8.20 | 31.0% |

**Centering the error.** Raising $k a b$ by a factor $(1+\varepsilon)$ changes the residual fraction to $-\varepsilon + (1+\varepsilon)L_0/L$. Over this range $L_0/L$ runs from 0.115 to 0.310, and $\varepsilon \approx 0.27$ centers the fraction at about $\pm 12\%$. The peak residual then falls from about 8.7 N·m to about 5.7 N·m, at the cost of a spring rate near 1120 N/m. The arm then slightly over-supports at low angles and under-supports at high angles. This is derived from the residual expression, so verify with a full model and the actual spring data.

**Mass error.** A 10% mass error ($\Delta m = 1.2$ kg) adds $\Delta m\,g\,l\cos\theta \approx 5.3$ N·m at $0^\circ$. Residual error from free length and from mass error combine, so budget both in the drive and brake sizing.

### Worked Example 2: Vertical Z Axis Compared Across Methods

**Requirements:** moving mass 15 kg, peak upward acceleration 5 m/s², $g = 9.81$ m/s².

With constant compensation force $F_c$ and a counterweight $m_{cw}$ over a pulley, the drive force during upward acceleration is:

$$F_{drive} = m(g + a) - F_c - m_{cw}(g - a)$$

| Method | Holding force from drive (N) | Peak force from drive (N) | Notes |
| --- | --- | --- | --- |
| Uncompensated | 147.15 | 222.15 | Full weight in the motor and brake |
| Counterweight, 15 kg | 0.00 | 150.00 | Accelerated mass doubles to 30 kg. Pulley and support carry about 294 N. |
| Pneumatic balancer, 147.15 N | 0.00 | 75.00 | Only the 15 kg is accelerated. Needs air and a lock. |

**Pneumatic sizing.** With a 50 mm bore ($A \approx 1.9635\times10^{-3}\ \text{m}^2$), the required gauge pressure is $147.15 / A \approx 0.749$ bar.

**Air spring effect.** With $p_{abs} \approx 1.76$ bar (gauge plus atmospheric), isothermal compression ($n = 1$) and total gas volume $V$ (cylinder plus reservoir), the rate is $k_{air} = p_{abs}A^2/V$:

| Reservoir volume | Rate (N/m) | Force change over 100 mm | Fraction of 147.15 N |
| --- | --- | --- | --- |
| 2 L | 339.8 | 34.0 N | 23.1% |
| 10 L | 68.0 | 6.8 N | 4.6% |

Fast, adiabatic motion raises the stiffness by up to a factor of 1.4. A larger reservoir or a regulator with adequate flow keeps the force close to constant.

### Worked Example 3: Pneumatic Contact-Force Compensation vs Orientation

**Requirements:** a 6 kg sanding tool, a target contact force of 80 N, a 32 mm bore ($A \approx 8.0425\times10^{-4}\ \text{m}^2$). The tool weight is $6 \times 9.81 = 58.86$ N.

| Tool axis angle $\alpha$ from downward vertical | Weight along axis (N) | Cylinder force (N) | Gauge pressure (bar) |
| --- | --- | --- | --- |
| $0^\circ$ (pointing down) | +58.86 | 21.14 | 0.263 |
| $45^\circ$ | +41.62 | 38.38 | 0.477 |
| $90^\circ$ (horizontal) | 0 | 80.00 | 0.995 |
| $180^\circ$ (pointing up) | −58.86 | 138.86 | 1.727 |

- The required pressure varies by more than 6:1 across orientations, so a fixed-pressure setting gives a large force error when the robot reorients the tool.
- For the pointing-down case, if the target force dropped below 58.86 N, the cylinder would have to pull back, which needs a double-acting arrangement.
- At low pressures such as 0.26 bar, regulator resolution and hysteresis matter. A seal friction of about 4 N (assumed) gives a force band near $\pm 4$ N, or about $\pm 5\%$ of 80 N.
- Pressure scheduling from robot pose or an inclinometer keeps the force accurate. Time lag in the regulator and air line limits how fast the schedule can change.

### Calculator Script

**Example**

```python
import math

G = 9.81

def zfl_spring_rate(m, l, a, b):
    return m * G * l / (a * b)

def spring_length(a, b, theta):
    return math.sqrt(a**2 + b**2 - 2 * a * b * math.sin(theta))

def residual_torque(m, l, a, b, k, l0, theta):
    L = spring_length(a, b, theta)
    t_grav = m * G * l * math.cos(theta)
    t_spring = k * (L - l0) * a * b * math.cos(theta) / L
    return L, t_grav, t_grav - t_spring

def z_drive_force(m, accel, f_const=0.0, m_cw=0.0):
    return m * (G + accel) - f_const - m_cw * (G - accel)

def pneumatic_setpoint(f_set, m, alpha_deg, bore_m):
    area = math.pi * bore_m**2 / 4.0
    f_cyl = f_set - m * G * math.cos(math.radians(alpha_deg))
    return f_cyl, f_cyl / area

def air_spring_k(p_gauge_pa, area, volume, n=1.0):
    return n * (p_gauge_pa + 101325.0) * area**2 / volume

def gas_spring(f1, stroke, progression):
    f2 = f1 * progression
    return f2, (f2 - f1) / stroke

def gas_force_at_temp(f_ref, t_c, t_ref_c=20.0):
    return f_ref * (t_c + 273.15) / (t_ref_c + 273.15)

def helical_rate(g_mod, d, big_d, n_active):
    return g_mod * d**4 / (8.0 * big_d**3 * n_active)

def balance_u_per(grade_g, rpm, mass_kg):
    omega = 2.0 * math.pi * rpm / 60.0
    e_mm = grade_g / omega
    return e_mm * 1000.0, e_mm * mass_kg * 1000.0

# Example 1: zero-free-length spring and free-length residual
m, l, a, b = 12.0, 0.45, 0.20, 0.30
k = zfl_spring_rate(m, l, a, b)
print(f"Zero-free-length spring rate k = {k:.1f} N/m")
print(f"Peak spring force = {k * spring_length(a, b, math.radians(-30)):.1f} N")
for d in (-30, 0, 30, 60):
    L, tg, res = residual_torque(m, l, a, b, k, 0.05, math.radians(d))
    print(f"theta={d:+d} deg  L={L:.3f} m  gravity={tg:.2f} N*m  residual={res:.2f} N*m ({100 * res / tg:.1f}%)")

# Example 2: vertical axis
area50 = math.pi * 0.05**2 / 4.0
cases = (("Uncompensated", {}),
         ("Counterweight 15 kg", {"m_cw": 15.0}),
         ("Pneumatic balancer", {"f_const": 15 * G}))
for name, kw in cases:
    hold = z_drive_force(15, 0.0, **kw)
    peak = z_drive_force(15, 5.0, **kw)
    print(f"{name}: hold {hold:.2f} N, peak {peak:.2f} N")
p_g = 15 * G / area50
for v_l in (2, 10):
    kk = air_spring_k(p_g, area50, v_l / 1000.0)
    print(f"Reservoir {v_l} L: k = {kk:.1f} N/m, change over 100 mm = {kk * 0.1:.1f} N ({100 * kk * 0.1 / (15 * G):.1f}%)")

# Example 3: contact-force compensation vs orientation
for alpha in (0, 45, 90, 180):
    f_cyl, p = pneumatic_setpoint(80.0, 6.0, alpha, 0.032)
    print(f"alpha={alpha} deg  cylinder force={f_cyl:.2f} N  gauge pressure={p / 1e5:.3f} bar")

# Gas spring and temperature
f2, kg = gas_spring(300.0, 0.100, 1.25)
print(f"Gas spring: F2 = {f2:.1f} N, rate = {kg:.0f} N/m")
for t in (0, 20, 40):
    print(f"  {t} C: F1 = {gas_force_at_temp(300.0, t):.1f} N")

# Helical spring rate (music wire, G about 79.3 GPa)
print(f"Helical spring rate = {helical_rate(79.3e9, 0.003, 0.024, 12):.0f} N/m")

# Unload hazard: 10 kg tool removed from an axis balanced for tool plus 8 kg carriage
print(f"Upward acceleration after unloading = {10 * G / 8:.1f} m/s^2")

# Rotor balance grade G6.3, 3000 rpm, 2 kg rotor
e_um, u_gmm = balance_u_per(6.3, 3000, 2.0)
print(f"e_per = {e_um:.1f} um, U_per = {u_gmm:.1f} g*mm")
```

**Output**

```text
Zero-free-length spring rate k = 882.9 N/m
Peak spring force = 384.8 N
theta=-30 deg  L=0.436 m  gravity=45.88 N*m  residual=5.26 N*m (11.5%)
theta=+0 deg  L=0.361 m  gravity=52.97 N*m  residual=7.35 N*m (13.9%)
theta=+30 deg  L=0.265 m  gravity=45.88 N*m  residual=8.67 N*m (18.9%)
theta=+60 deg  L=0.161 m  gravity=26.49 N*m  residual=8.20 N*m (31.0%)
Uncompensated: hold 147.15 N, peak 222.15 N
Counterweight 15 kg: hold 0.00 N, peak 150.00 N
Pneumatic balancer: hold 0.00 N, peak 75.00 N
Reservoir 2 L: k = 339.8 N/m, change over 100 mm = 34.0 N (23.1%)
Reservoir 10 L: k = 68.0 N/m, change over 100 mm = 6.8 N (4.6%)
alpha=0 deg  cylinder force=21.14 N  gauge pressure=0.263 bar
alpha=45 deg  cylinder force=38.38 N  gauge pressure=0.477 bar
alpha=90 deg  cylinder force=80.00 N  gauge pressure=0.995 bar
alpha=180 deg  cylinder force=138.86 N  gauge pressure=1.727 bar
Gas spring: F2 = 375.0 N, rate = 750 N/m
  0 C: F1 = 279.5 N
  20 C: F1 = 300.0 N
  40 C: F1 = 320.5 N
Helical spring rate = 4840 N/m
Upward acceleration after unloading = 12.3 m/s^2
e_per = 20.1 um, U_per = 40.1 g*mm
```

All inputs are illustrative and must be replaced with datasheet and application values.

### Dynamics and Control Considerations

| Effect | Consequence | Mitigation |
| --- | --- | --- |
| **Added inertia** (counterweights) | Slower acceleration, higher reaction loads on the arm | Prefer springs, gas or air for fast axes. Keep counterweight lever arms short. |
| **Friction and hysteresis** (gas spring seals, cylinder seals, rope and pulleys) | Force error that changes with direction, stick-slip | Low-friction cylinders, good alignment, include friction in the residual budget. |
| **Compensator stiffness** (gas and air springs) | Force changes with stroke, creating a position-dependent load | Larger reservoir, longer lever arms, linkage geometry that matches the torque curve. |
| **Neutral equilibrium** (exactly balanced systems) | Arm drifts to wherever small imbalance and friction push it | Brake or servo hold during processing. Use drift as a feature for hand guiding. |
| **Spring surge and resonance** | Oscillation of a long, light spring at certain frequencies | Check the spring's natural frequency against motion content. Damp or shorten the spring. |
| **Air line and regulator dynamics** | Lag in force response, limiting force-control bandwidth | Short lines, nearby reservoir, high-flow regulator, avoid fast pressure changes in the loop. |
| **Temperature** | Gas spring force changes about 0.3% per kelvin. Air spring pressure drifts. | Measure at operating temperature and allow margin. |
| **Reaction on the robot** | A compensator that mounts to the tool or flange adds mass and moves the CoG | Update load data and check the robot's payload and moment limits. |

For **force-controlled processes**, the compensator's stiffness and friction appear as a disturbance or as an extra spring in the force loop. Prefer a very compliant, low-friction compensator, and compensate the tool weight so the controller regulates only the process force.

### Integration with the Robot and Tool Changer

1. **Load data.** Enter the combined mass, CoG and inertia of the tool and its compensator into the robot controller. A compensator on the tool adds to the payload.
2. **Tool recipes.** Store per-tool mass, CoG and pressure or preload values. Apply the recipe after coupling and verify before releasing any lock.
3. **Mounting.** Mount compensators with the manufacturer's alignment and side-load limits. Avoid side loads on gas-spring rods and cylinder rods.
4. **Utilities.** A pneumatic compensator needs a clean, dry air supply with filtering and a relieving regulator. Route flexible lines clear of the tool changer's motion range.
5. **Mechanical stops.** Provide hard stops or limit-switch fences on balanced axes so that over-balance or loss of air cannot drive the axis past its range.
6. **Sensors.** Monitor pressure (pneumatic), tool-present and lock-engaged signals. Add diagnostics for a drifting balance, such as rising holding current.
7. **Robot balancers.** Never exceed the robot's load diagram, and follow the manufacturer's service intervals for balancer pressure or springs.

```mermaid
sequenceDiagram
    participant C as Cell Controller
    participant R as Robot
    participant B as Balancer
    participant T as Tool Changer
    C->>R: Move to tool stand
    R->>B: Engage transport lock or rest on hard stop
    B-->>C: Axis secured
    C->>T: Unlock tool
    T-->>C: Tool released
    C->>T: Couple next tool
    T-->>C: Locked and verified
    C->>B: Apply recipe pressure or preload
    B-->>C: Pressure in window
    C->>R: Update load data and release lock
    R-->>C: Ready
```

### Safety

**Key Points**

- **Over-balance on unloading.** If the tool is removed from a balanced axis, the compensator force no longer matches the remaining weight and the axis accelerates upward. For a balance set for a 10 kg tool plus an 8 kg carriage, removing the tool leaves a 98.1 N unbalanced force on 8 kg, about 12.3 m/s² (1.25 g). Secure the axis before unloading, with a lock, hard stop or controlled drive hold.
- **Stored energy.** Springs, gas springs and pressurized cylinders hold energy. Never disassemble a loaded or pressurized compensator. Use manufacturer procedures and captive hardware.
- **Loss of air.** A pneumatic balancer lets the load fall on air loss unless a check valve, pressure-holding valve or mechanical lock keeps it up. Add a hold for the specific failure case.
- **Spring or cable failure.** Fatigue breaks can drop or throw the load. Use redundant or fail-safe arrangements where a fall is hazardous, and guard or contain springs.
- **Gas springs.** They are pressurized vessels. Do not heat, drill or open them, and follow supplier guidance. Regional pressure-equipment rules may apply.
- **Pinch and crush points.** Linkages, pulleys, drums and counterweights create shear points. Guard them.
- **Brake and lock logic.** Compensation reduces holding load but does not replace a brake. Interlock motion with lock state, and size brakes for the residual plus the worst-case mass error.
- **Hand guiding.** A wrong load setting can cause unexpected motion when the operator lets go. Verify load data and test with a safe release.
- **Collaborative operation.** Added mass and a shifted CoG change contact forces. Re-evaluate per ISO/TS 15066 and the cell risk assessment.

Relevant standards (confirm editions and applicability for the project): ISO 12100 (risk assessment), ISO 10218-1 and ISO 10218-2 (industrial robot and robot-system safety), ISO 13849-1 (safety-related control system parts), ISO 14118 (prevention of unexpected start-up), ISO 14120 (guards), IEC 60204-1 (electrical equipment of machines), ISO 4414 (pneumatic fluid power safety), ISO 21940-11 (rotor balance quality), EN 13906 series (helical spring design), and ISO 9409-1 (robot flange). Include every compensator in the machine risk assessment.

### Failure Modes and Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Arm sags or rises when released | Wrong mass or CoG entered, compensator out of adjustment, wrong tool recipe | Re-enter load data, re-run identification, reset preload or pressure |
| Axis drifts slowly | Gas leakage, regulator drift, worn seals, slightly unbalanced neutral equilibrium | Check pressure or charge, replace seals or gas spring, rely on a brake for holding |
| Force varies with position | Spring or air stiffness, linkage geometry not matched, small reservoir | Add reservoir, tune geometry, use a constant-force element |
| Contact force error that changes with direction | Seal friction hysteresis | Use a low-friction cylinder, check alignment, include friction in the budget |
| Contact force wrong after reorienting tool | Fixed pressure with orientation-dependent weight | Schedule pressure by orientation or use an inclinometer |
| Spring breaks or hooks crack | Fatigue, overstress, corrosion | Recheck stress range, use a better spring design, replace on a schedule |
| Gas spring loses force | Leakage, high temperature, seal wear | Replace, and verify temperature and stroke limits |
| Rope or chain wear on counterweight | Misalignment, small pulley diameter, corrosion | Replace, check pulley size and alignment, add a safety catch |
| Axis shoots up when tool removed | Over-balance on unloading | Add transport lock, follow the unload sequence, interlock tool release |
| Motor overheats on vertical axis | Compensator under-sized or out of adjustment | Verify balance, recompute RMS torque, check brake release |
| Noise or buzzing | Spring surge, loose mounting, regulator hunting | Add damping, tighten mounts, adjust regulator or use a larger reservoir |
| Robot overload alarms | Tool mass or CoG beyond the load diagram | Reduce tool mass or offset, check balancer service state |

### Commissioning and Maintenance

1. **Mechanical inspection.** Verify mounting torque, alignment, clearances, stops and guarding.
2. **Load data.** Enter or identify mass, CoG and inertia for every tool and orientation, then verify with the arm released at several poses.
3. **Balance check.** Measure residual torque or force across the range (current in a drive, F/T reading or a spring scale) and compare with the design residual.
4. **Adjust.** Set spring preload, anchor position or pressure to center the residual, then lock the adjustment.
5. **Temperature check.** Verify the balance at the working temperature if gas springs or air springs are used.
6. **Unload test.** With a safe lock engaged, verify behavior when the tool is removed and refitted, including the recipe change.
7. **Failure tests.** Verify behavior on loss of air, power loss and emergency stop, and test brake and lock holding.
8. **Preventive maintenance.** Inspect springs, hooks, cables, pulleys, seals, gas spring force, regulator filters and drains on a cycle- or hours-based schedule. Track holding current, residual torque, regulator pressure and drift as condition indicators.
9. **Records.** Keep spring, gas-spring and balancer service records and replacement dates.

### Best Practices Summary

**Key Points**

- Compute the gravity load across the full range, including every tool the robot may carry.
- Choose the compensator by dynamics, adjustability and failure behavior. Counterweights are exact but add inertia, springs and gas springs are light but approximate, pneumatics are adjustable but need air and a lock.
- For pivoting links, use a zero-free-length geometry with $kab = mgl$, and budget the residual from free length, friction and mass error.
- For constant-force tools, compensate the tool weight with an orientation-dependent pressure schedule.
- Keep the drive sized for residual plus dynamic loads, and keep a brake for holding.
- Treat tool changes as a balancing event. Switch recipes and load data, and secure the axis before unloading.
- Plan for stored-energy hazards: loss of air, spring failure and over-balance on unloading.
- Balance spinning tools dynamically to the required grade, separate from static gravity compensation.

**Conclusion**

Counterbalance and gravity compensation devices let the drive handle only dynamic and process loads. They reduce motor, gearbox and brake size and enable smooth force control and hand guiding. Their success depends on knowing the load, matching the device's force profile to the gravity curve, and designing for what happens when the load changes or the device fails. The sizing calculation, the unload and fail-safe logic, and the tool-change recipes carry as much weight as the choice of spring, gas or air.

**Related Topics**

- Constant-force and compliance devices for robotic finishing
- Robot tool changers and payload, moment and inertia verification
- Rotating and indexing tool modules
- Collision protection and breakaway devices
- Pneumatic circuit design for end-effectors
- Spring and gas spring design and fatigue
- Load identification and hand guiding for collaborative robots
- Dynamic balancing of rotating tools (ISO 21940)