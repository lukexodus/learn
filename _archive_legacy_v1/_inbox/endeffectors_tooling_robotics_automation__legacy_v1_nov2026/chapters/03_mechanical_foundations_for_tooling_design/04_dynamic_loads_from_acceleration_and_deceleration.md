## Dynamic Loads from Acceleration and Deceleration


### Purpose and Scope

A robot end-effector is almost never at rest. Every start, stop, direction change, and rotation of the arm accelerates the tool and the workpiece, and that acceleration produces **inertial loads** proportional to mass. These loads add to gravity and process forces and often govern the design of fingers, brackets, adapters, fasteners, vacuum cups, and the grip force. Deceleration during a protective stop can be several times larger than programmed acceleration, and impacts and collisions add short, high-amplitude loads.

This reference covers:

- The physical basis: Newton's second law, d'Alembert's principle, and the equivalent static load method
- Motion profiles (trapezoidal, S-curve, cycloidal) and how they set peak acceleration and jerk
- Acceleration at an offset point on a rotating tool
- Vertical and horizontal load cases
- The wrench transmitted through the flange under acceleration
- Dynamic grip requirements for friction, vacuum, and unclamped carriers
- Deceleration, stopping distance, and emergency stops
- Impulsive loads, dynamic amplification, and collision estimates
- Structural response of cantilevered tooling and vibration mitigation
- Fatigue, fastener slip checks, load case matrices, and a Python implementation

Terms used throughout:

- **Inertial load**: the apparent force $-m\vec a$ that appears on a free body diagram when a body accelerates (d'Alembert's principle: adding $-m\vec a$ turns a dynamic problem into a static equilibrium problem).
- **Load on the flange**: the force and moment the tool exerts on the robot's mechanical interface (the flange). It is the negative of what the robot applies to the tool.
- **COG**: center of gravity, which equals the center of mass in uniform gravity.
- **Jerk**: the time derivative of acceleration, $j=\dot a$.
- **Dynamic amplification factor (DAF)**: the ratio of the peak dynamic response of an elastic structure to the response under the same load applied slowly.
- **Natural frequency** $f_n$: the frequency at which a structure oscillates freely.
- **Equivalent static load**: a constant load that produces the same peak stress or reaction as a dynamic event, used for strength checks.

---

### Physical Basis

#### Newton's Second Law and the Load on the Flange

For a tool body of mass $m$ whose COG has acceleration $\vec a_G$ in a world frame, with gravity vector $\vec g=(0,0,-9.81)\ \text{m/s}^2$, the net force the robot must apply to the tool is:

$$\vec F_{R}=m\left(\vec a_G-\vec g\right)$$

The load on the flange is the reaction:

$$\vec F_{load}=m\left(\vec g-\vec a_G\right)$$

The term $-m\vec a_G$ is the inertial load. It points opposite to the acceleration.

#### The g-Load Factor

It is convenient to express acceleration as a multiple of gravity:

$$n=\frac{a}{g}$$

A tool accelerating at $6\ \text{m/s}^2$ experiences $n\approx0.61$, so its inertial load is about 61% of its weight, in a direction that depends on the motion.

#### Equivalent Static Load Method

For preliminary design, the peak inertial force $m\,a_{peak}$ is applied at the COG in the worst direction, combined vectorially with weight and process loads, and the resulting static problem is solved with free body diagrams. This is conservative for slow loading and non-conservative when loading is fast relative to the structure's natural period (see Impulsive, Impact, and Collision Loads).

**Key Points**

- Inertial load scales linearly with mass and with acceleration, and its moment scales with the COG offset from the point of interest.
- The worst direction is whichever sign combination of weight and inertial terms gives the largest effect on the check being performed (grip slip, bending, flange moment, and so on), so several directions must be checked.
- Peak acceleration, not average acceleration, governs strength and grip. Average or RMS values govern drive heating and are not used for structural checks.

---

### Motion Profiles and Peak Acceleration

The programmed motion profile sets the acceleration and jerk history that tooling experiences. For a rest-to-rest move of distance $D$ in time $T$, the peak acceleration depends strongly on the profile shape.

| Profile | Peak acceleration | Peak velocity | Comment |
| --- | --- | --- | --- |
| Constant-acceleration (triangular velocity, bang-bang) | $4D/T^2$ | $2D/T$ | Lowest peak acceleration for given $D$ and $T$, but infinite jerk at the switching instants |
| Trapezoidal velocity, equal thirds (accelerate, cruise, decelerate) | $4.5D/T^2$ | $1.5D/T$ | Common default in robot controllers |
| Modified trapezoid (cam-design profile) | approximately $4.89D/T^2$ | $2.0D/T$ | Finite jerk |
| Modified sine | approximately $5.53D/T^2$ | $1.76D/T$ | Finite jerk |
| Cycloidal | $2\pi D/T^2\approx6.28D/T^2$ | $2D/T$ | Smooth, zero acceleration at both ends, $j_{max}=4\pi^2D/T^3$ |

The trapezoid and cycloidal figures follow directly from the profile definitions. The modified-trapezoid and modified-sine coefficients are standard cam-motion values, and individual controllers may implement profiles differently.

#### Trapezoidal Move with Limits

With velocity limit $v_{max}$ and acceleration limit $a_{max}$, a move of distance $D$ reaches cruise speed only if $D\ge v_{max}^2/a_{max}$. Then:

$$t_{acc}=\frac{v_{max}}{a_{max}},\qquad T=\frac{D}{v_{max}}+\frac{v_{max}}{a_{max}}$$

Otherwise the profile is triangular with:

$$v_{pk}=\sqrt{D\,a_{max}},\qquad T=2\sqrt{\frac{D}{a_{max}}}$$

#### Jerk-Limited (S-Curve) Profiles

An S-curve ramps acceleration instead of switching it instantly. With jerk limit $j$, the acceleration ramp time is:

$$t_j=\frac{a_{max}}{j}$$

Ramping acceleration reduces the excitation of tool and arm vibration modes (see Impulsive, Impact, and Collision Loads) at the cost of slightly longer cycle time.

**Example**

A tool and payload of 8 kg moves 0.8 m with $v_{max}=1.5$ m/s and $a_{max}=6$ m/s². The distance needed to reach cruise is $1.5^2/6=0.375$ m, which is less than 0.8 m, so the profile has a cruise phase:

- $t_{acc}=1.5/6=0.25$ s
- $T=0.8/1.5+0.25=0.783$ s
- Peak inertial force: $8\times6=48$ N, which is 61% of the 78.5 N weight

For the same $D$ and $T$, a constant-acceleration profile needs $4D/T^2=5.22\ \text{m/s}^2$, and a cycloidal profile needs $2\pi D/T^2=8.19\ \text{m/s}^2$. Smoothness has a cost in peak acceleration.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 400" width="100%" role="img" font-family="sans-serif" font-size="12" fill="currentColor">
<title>Trapezoidal Motion Profile and Inertial Load (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-size="15" font-weight="bold">Trapezoidal Motion Profile and Inertial Load (svg_diagram)</text>
<text x="70" y="48">Velocity v(t)</text>
<line x1="70" y1="160" x2="670" y2="160" stroke="currentColor" />
<line x1="70" y1="60" x2="70" y2="160" stroke="currentColor" />
<polyline points="70,160 230,75 470,75 630,160" fill="none" stroke="currentColor" stroke-width="2" />
<text x="350" y="68" text-anchor="middle">v_max (cruise)</text>
<line x1="230" y1="75" x2="230" y2="345" stroke="currentColor" stroke-dasharray="4 4" stroke-opacity="0.5" />
<line x1="470" y1="75" x2="470" y2="345" stroke="currentColor" stroke-dasharray="4 4" stroke-opacity="0.5" />
<line x1="630" y1="160" x2="630" y2="345" stroke="currentColor" stroke-dasharray="4 4" stroke-opacity="0.5" />
<text x="70" y="188">Acceleration a(t)</text>
<line x1="70" y1="270" x2="670" y2="270" stroke="currentColor" />
<line x1="70" y1="195" x2="70" y2="320" stroke="currentColor" />
<polyline points="70,270 70,225 230,225 230,270 470,270 470,315 630,315 630,270" fill="none" stroke="currentColor" stroke-width="2" />
<text x="150" y="217" text-anchor="middle">+a_max</text>
<text x="550" y="333" text-anchor="middle">-a_max</text>
<text x="350" y="262" text-anchor="middle">a = 0 (cruise)</text>
<line x1="70" y1="350" x2="230" y2="350" stroke="currentColor" />
<line x1="230" y1="350" x2="470" y2="350" stroke="currentColor" />
<line x1="470" y1="350" x2="630" y2="350" stroke="currentColor" />
<text x="150" y="366" text-anchor="middle">t_acc</text>
<text x="350" y="366" text-anchor="middle">t_cruise</text>
<text x="550" y="366" text-anchor="middle">t_dec</text>
<text x="360" y="390" text-anchor="middle" font-size="11">Load on flange = m(g - a): the inertial term -m*a opposes the acceleration</text>
</svg>

---

### Acceleration at an Offset Point on a Rotating Tool

Tool COGs sit at some distance from the wrist axes, so rotation of the arm and wrist produces acceleration of the COG even when the flange origin does not translate. For a point at position $\vec r$ (from the flange origin to the point) on a body with angular velocity $\vec\omega$ and angular acceleration $\vec\alpha$:

$$\vec a_P=\vec a_O+\vec\alpha\times\vec r+\vec\omega\times\left(\vec\omega\times\vec r\right)$$

The terms are the origin acceleration, the **tangential** acceleration $\alpha r_\perp$ (perpendicular to the radius), and the **centripetal** acceleration $\omega^2r_\perp$ (toward the axis), where $r_\perp$ is the perpendicular distance from the rotation axis.

| Rotation | $\omega$ (rad/s) | $\alpha$ (rad/s²) | Radius (m) | Centripetal $\omega^2r$ (m/s²) | Tangential $\alpha r$ (m/s²) |
| --- | --- | --- | --- | --- | --- |
| Wrist roll, compact tool | 3 | 20 | 0.18 | 1.62 | 3.6 |
| Wrist pitch, long tool | 6 | 40 | 0.40 | 14.4 | 16.0 |
| Base axis swing, reaching arm | 2 | 8 | 1.50 | 6.0 | 12.0 |
| Fast SCARA-style swing (illustrative) | 8 | 60 | 0.50 | 32.0 | 30.0 |

Centripetal terms grow with the square of speed, so they matter most for fast swings and long tools. Tangential terms grow with the radius and with the acceleration of the rotating axis.

**Key Points**

- Rotation transforms a modest angular acceleration into a large linear acceleration when the radius is large. A tool with a long overhang is penalized twice: more tip acceleration and a longer moment arm.
- Rotational inertial torque $\mathbf I_G\vec\alpha$ acts in addition to the linear terms and must be included when the angular acceleration is large.

---

### Vertical and Horizontal Motion Cases

For vertical motion, the sign of the acceleration relative to gravity determines whether the payload feels heavier or lighter. Let $a\ge0$ be the magnitude of the vertical acceleration of the tool:

| Case | Acceleration direction | Load on flange (vertical) |
| --- | --- | --- |
| Accelerating upward from rest | Up | $m(g+a)$, heavier |
| Decelerating while moving down | Up | $m(g+a)$, heavier |
| Accelerating downward from rest | Down | $m(g-a)$, lighter |
| Decelerating while moving up | Down | $m(g-a)$, lighter |
| Constant velocity | None | $mg$ |

When $a\ge g$ in the downward-acceleration cases, an unclamped payload loses contact with its support, which matters for pick-and-place of parts resting on fork, tray, or platen tools. Grip and structural checks are normally governed by the heavier cases.

For horizontal motion the inertial force is perpendicular to gravity and combines with weight as a vector of magnitude:

$$F=m\sqrt{g^2+a_h^2}$$

The direction rotates away from vertical by $\arctan(a_h/g)$.

---

### Wrench at the Flange Under Acceleration

The complete dynamic effect of the tool on the robot is a force and moment (wrench) at the flange origin. Using the rigid-body (Newton-Euler) relations, with the tool inertia tensor $\mathbf I_G$ about its COG (the symmetric matrix of moments and products of inertia), all vectors in one frame, and $\vec r$ the vector from the flange origin to the COG:

$$\vec a_G=\vec a_O+\vec\alpha\times\vec r+\vec\omega\times\left(\vec\omega\times\vec r\right)$$



$$\vec F_{load}=m\left(\vec g-\vec a_G\right)$$



$$\vec M_{load}=\vec r\times\vec F_{load}-\mathbf I_G\vec\alpha-\vec\omega\times\left(\mathbf I_G\vec\omega\right)$$

In the static limit ($\vec a_G=\vec\alpha=\vec\omega=\vec0$) this reduces to the weight and its moment. The last two terms of the moment equation are the rotational inertial reaction and the gyroscopic term. The gyroscopic term vanishes for rotation about a principal axis at constant rate.

**Example**

A tool of mass 6.0 kg has its COG at $\vec r=(0.02,\,0,\,0.18)$ m in the flange frame, with $\mathbf I_G=\mathrm{diag}(0.04,\,0.05,\,0.02)\ \text{kg·m}^2$. The tool axis is horizontal, so gravity in the flange frame is $\vec g=(-9.81,\,0,\,0)$ m/s² (flange $x$ axis pointing up).

*Case 1: translation only,* flange origin acceleration $\vec a_O=(0,\,6,\,3)$ m/s²:

- $\vec F_{load}=6\left[(-9.81,0,0)-(0,6,3)\right]=(-58.86,\,-36.0,\,-18.0)$ N, with magnitude 71.3 N versus 58.9 N static
- $\vec M_{load}=\vec r\times\vec F_{load}=(6.48,\,-10.23,\,-0.72)$ N·m, with magnitude 12.1 N·m versus 10.6 N·m static

*Case 2: add a pitch angular acceleration* $\vec\alpha=(0,\,20,\,0)$ rad/s²:

- $\vec a_G=\vec a_O+\vec\alpha\times\vec r=(3.6,\,6,\,2.6)$ m/s²
- $\vec F_{load}=(-80.46,\,-36.0,\,-15.6)$ N, magnitude 89.5 N
- $\mathbf I_G\vec\alpha=(0,\,1.0,\,0)$ N·m, so $\vec M_{load}=(6.48,\,-15.17,\,-0.72)$ N·m, magnitude 16.5 N·m

The dynamic moment is about 56% higher than the static value. The flange wrench for each load case must be compared with the robot manufacturer's rated payload, COG distance, and wrist moment limits for the specific model.

---

### Holding the Payload Under Acceleration

#### Friction Grip

For a two-jaw friction gripper with $n$ friction contacts and friction coefficient $\mu$, the friction available is limited by $f\le\mu N$ at each contact. The friction force must resist the component of the payload's weight-plus-inertial force that lies **in the plane of the contact surfaces**. With $\vec F_p=m(\vec g-\vec a)$ (the same expression applies to its negative, which is the force the gripper applies) and $\hat n$ the jaw normal direction:

$$F_{\parallel}=\left\|\vec F_p-(\vec F_p\cdot\hat n)\,\hat n\right\|,\qquad N\ge\frac{S\,F_\parallel}{n\,\mu}$$

where $S$ is a safety factor chosen from the applicable standards and risk assessment.

The component along the jaw normal, $F_n=\vec F_p\cdot\hat n$, is reacted as a difference between the two jaw normal forces. If the fingers have equal stiffness, each jaw force changes by $\pm F_n/2$ from the nominal clamp force, so the nominal force per jaw must exceed $|F_n|/2$ to keep both contacts loaded. The total friction capacity $\mu(N_1+N_2)$ is unchanged while both contacts remain loaded.

**Example**

A 5 kg part is gripped by two flat jaws with $\mu=0.3$ (assumed). The tool accelerates at $(a_x,a_y,a_z)=(4,\,3,\,5)$ m/s², with $y$ along the jaw normal and $z$ up. The safety factor is $S=2$.

$$\vec F_p=5\,(-4,\,-3,\,-9.81-5)=(-20,\,-15,\,-74.05)\ \text{N}$$

- In-plane load: $F_\parallel=\sqrt{20^2+74.05^2}=76.7$ N
- Required clamp force per jaw: $N=2\times76.7/(2\times0.3)\approx256$ N
- Minimum jaw force to keep both contacts loaded: $15/2=7.5$ N, which is far below 256 N and therefore not governing

For comparison, a static hold at the same safety factor needs $2\times5\times9.81/0.6\approx164$ N, so the dynamic requirement is about 56% higher.

**Indicative friction coefficients** (static, order of magnitude; behavior varies with material, finish, contamination, and wear, so measure for the real pair):

| Pair | Indicative $\mu$ |
| --- | --- |
| Clean dry steel on steel | 0.4 to 0.8 |
| Oily steel on steel | 0.1 to 0.2 |
| Polyurethane or rubber pad on clean dry metal | 0.5 to 1.0 |
| Polyurethane or rubber pad on oily metal | 0.2 to 0.4 |

[Inference] These are general design-guideline magnitudes, not measured values for a specific product.

#### Form Closure

If the part sits in a shaped pocket that blocks motion in the direction of acceleration, geometry carries the inertial load and friction is a secondary backup. Form-closed holding is generally the most robust response to high accelerations and to emergency-stop decelerations.

#### Vacuum Holding

For $n$ cups of area $A$ at gauge vacuum $\Delta p$, the theoretical normal holding force is $n\Delta pA$. With the load acting normal to the cup faces (lifting a part held on a horizontal face):

$$n\,\Delta p\,A\ge S\,m\,(g+a_z)$$

With the load acting in shear (a part held on a vertical face), friction carries it:

$$\mu\,n\,\Delta p\,A\ge S\,m\sqrt{(g+a_z)^2+a_h^2}$$

A part whose COG sits at height $h$ above the cup plane under horizontal acceleration $a_h$ also experiences a tipping moment $m a_h h$. Two cup rows separated by distance $s$ react it as a pair of normal forces of magnitude $m a_h h/s$ added to one row and removed from the other.

**Example**

A 5 kg part is lifted by horizontal-face vacuum cups with $a_z=5$ m/s², $S=2$, and 50 mm cups at 60 kPa gauge vacuum. Each cup gives $A=1.96\times10^{-3}\ \text{m}^2$ and $F\approx118$ N. The required holding force is $2\times5\times14.81=148$ N, so two cups (236 N) suffice on paper.

[Inference] Suppliers commonly recommend a larger safety factor for vertical-face (shear) holds than for horizontal lifts, and real capacity depends on seal quality, surface roughness, porosity, and cup deformation. Confirm sizing against the cup supplier's guidance.

#### Unclamped Carriers: Slip and Tip Limits

Forks, trays, and platen tools carry a part by support alone. Two limits bound the horizontal acceleration $a_h$:

$$a_{slip}=\mu g,\qquad a_{tip}=g\,\frac{b/2}{h}$$

where $b$ is the support width in the direction of acceleration and $h$ is the height of the part's COG above the support surface. A tray carries a part with $\mu=0.3$, $b=0.20$ m, and $h=0.15$ m, so $a_{slip}=2.94\ \text{m/s}^2$ and $a_{tip}=6.54\ \text{m/s}^2$. Slip governs, and the carry acceleration should stay well below 2.94 m/s². During a protective stop the deceleration may exceed this limit, so a retaining feature (a lip, fence, or clamp) is needed if the part must not move.

---

### Deceleration and Stopping

#### Stopping Relations

For a constant deceleration $a_d$ from speed $v$:

$$t_{stop}=\frac{v}{a_d},\qquad s_{stop}=\frac{v^2}{2a_d}=\frac12v\,t_{stop}$$

The inertial force during the stop is $m a_d$, directed along the original motion (it pushes the payload forward relative to the stopping tool).

#### Stop Types

Industrial standards (for example IEC 60204-1) define three stop categories used by robot controllers:

| Category | Behavior | Dynamic consequence |
| --- | --- | --- |
| 0 | Immediate removal of drive power, brakes apply | Uncontrolled stop, shortest time, highest decelerations and loads on the tool |
| 1 | Controlled stop using drives, then power removed | Deceleration set by the controller, usually lower than a brake stop |
| 2 | Controlled stop with power maintained | Lowest loading, position retained |

Which categories a given robot supports, and how stops are triggered by safeguards or collision detection, depends on the controller and the safety configuration. Robot manufacturers publish stopping time and distance data for their models under specified loads and speeds, and these values should be used for tooling load cases in place of assumed programmed decelerations.

#### Brake-Limited Deceleration

During a brake stop of a rotary axis, the angular deceleration is approximately:

$$\alpha_{stop}\approx\frac{\tau_{brake}+\tau_{friction}\pm\tau_{gravity}}{I_{axis}}$$

where $I_{axis}$ is the total inertia about the axis (robot links plus tool and payload) and the sign of the gravity torque depends on whether it assists or opposes the stop. Heavier or longer tools raise $I_{axis}$, which lowers deceleration and lengthens stopping distance, while brake engagement delay adds travel before the stop begins. The values depend on the specific robot and its configuration.

**Example**

An 8 kg tool and payload moves at $v=1.5$ m/s when a stop is initiated.

| Stop | $a_d$ (m/s²) | $t_{stop}$ (s) | $s_{stop}$ (m) | Inertial force $ma_d$ (N) | Multiple of weight (78.5 N) |
| --- | --- | --- | --- | --- | --- |
| Controlled deceleration | 6 | 0.25 | 0.1875 | 48 | 0.61 |
| Brake stop (illustrative assumption) | 30 | 0.05 | 0.0375 | 240 | 3.06 |

The brake stop loads the tool five times as hard as the controlled stop, even though it halts the arm much sooner. Grip force, finger strength, and fastener checks must be made for the loads of the worst credible stop, not for the programmed trajectory.

**Key Points**

- Stop distance falls with the inverse of deceleration, but tool load rises in direct proportion. Safety engineering optimizes the stopping distance while the tool design must survive the resulting loads.
- Emergency-stop loads are rare but can be the governing strength case. Include them as a distinct load case.

---

### Impulsive, Impact, and Collision Loads

#### Dynamic Amplification of Suddenly Applied Loads

A linear elastic structure with natural frequency $f_n$ (natural period $T_n=1/f_n$) responds to a load that rises linearly to a final value $F$ over a rise time $t_r$ and then holds constant. For an undamped single-mode system the peak response relative to the static response $F/k$ is:

$$\mathrm{DAF}=1+\frac{\left|\sin(\pi f_nt_r)\right|}{\pi f_nt_r}$$

Limiting behavior:

- $t_r\to0$ (instantaneous step): $\mathrm{DAF}\to2$
- $f_nt_r$ an integer: $\mathrm{DAF}=1$ (the ramp ends in phase with the oscillation and leaves no residual vibration)
- $f_nt_r\gg1$ (slow ramp): $\mathrm{DAF}\to1$, bounded above by $1+1/(\pi f_nt_r)$

Other pulse shapes give different values. [Inference] For a half-sine pulse, the peak amplification of an undamped single-mode system reaches roughly 1.76 when the pulse duration is about 0.8 of the natural period. Consult shock-response-spectrum references for the pulse and damping of interest.

Damping reduces the peak somewhat. Real tooling has multiple modes, so the single-mode DAF is a screening estimate. The slowest (lowest-frequency) mode that couples to the loading usually dominates.

#### Collision with an Elastic Contact

For a body of mass $m$ striking an obstacle of contact stiffness $k$ at speed $v$, equating kinetic and elastic energy ($\tfrac12mv^2=\tfrac12kx^2$) gives:

$$x_{max}=v\sqrt{\frac{m}{k}},\qquad F_{max}=kx_{max}=v\sqrt{k\,m}$$

This neglects damping and the mass of the elastic element, so it is an upper-bound estimate.

**Example**

An 8 kg tool strikes a rigid fixture at 0.25 m/s, with effective contact stiffness $k=2\times10^5$ N/m (assumed):

$$F_{max}=0.25\sqrt{2\times10^5\times8}\approx316\ \text{N}$$

The force is four times the weight of the tool. Halving the stiffness (a compliant bumper or compliance device) reduces the peak force by a factor of $\sqrt2$, but it increases the travel to $x_{max}=v\sqrt{m/k}$.

#### Drop and Jam

For a load $W$ dropped through height $h$ onto an elastic member with static deflection $\delta_{st}=W/k$, the equivalent static force is:

$$F_{max}=W\left(1+\sqrt{1+\frac{2h}{\delta_{st}}}\right)$$

#### Gripper Jaw Closing Impact

When the jaws close on a part at speed $v$, the contact transmits an impact pulse before the clamp force builds up. The estimate $F_{max}=v\sqrt{k\,m_{eff}}$ applies with $m_{eff}$ the effective moving mass of the finger and linkage as seen at the contact. Slowing the final approach (a cushioned or force-limited closing stroke) is the usual remedy.

---

### Structural Response of Cantilevered Tooling

#### Natural Frequency

A tool arm that projects from the flange behaves approximately as a cantilever with an end mass. With flexural rigidity $EI$, length $L$, end mass $M$, and beam mass $m_b$:

$$k=\frac{3EI}{L^3},\qquad f_n=\frac{1}{2\pi}\sqrt{\frac{3EI}{\left(M+\tfrac{33}{140}m_b\right)L^3}}$$

The factor $33/140\approx0.236$ is the standard effective-mass fraction of a uniform cantilever. The end deflection under a static transverse load $F$ is $\delta=F/k$. The root bending stress is $\sigma=Mc/I$ with $M=F L$.

**Example**

An aluminum square tube of 40 mm side and 3 mm wall has $I=1.02\times10^{-7}\ \text{m}^4$ and $E=70$ GPa. It projects $L=0.40$ m and carries an end mass $M=3$ kg. The beam mass is 0.48 kg.

- $k=3EI/L^3\approx3.35\times10^5$ N/m
- $M_{eff}=3+0.236\times0.48=3.11$ kg
- $f_n=\dfrac{1}{2\pi}\sqrt{3.35\times10^5/3.11}\approx52.2$ Hz, so $T_n\approx19.2$ ms
- A transverse inertial load of $3\times10=30$ N gives $\delta\approx0.09$ mm, a root moment of 12 N·m, and a stress of about 2.4 MPa (small for this section)

For this tool, the dynamic amplification of a ramped load depends strongly on the ramp time $t_r$ (undamped single-mode estimate):

| Ramp time $t_r$ | $f_nt_r$ | DAF |
| --- | --- | --- |
| 5 ms | 0.26 | 1.89 |
| 20 ms | 1.04 | 1.04 |
| 30 ms | 1.57 | 1.20 |
| 50 ms | 2.61 | 1.11 |

A sharp start or stop (5 ms ramp) nearly doubles the effective load, and the amplification varies non-monotonically with ramp time because of the phase alignment between the ramp and the oscillation. The robot's own joint and gearbox compliance forms additional, usually lower-frequency modes that can dominate the tool-tip motion [Inference], so tool natural frequency should be checked against the robot's modes and against the motion profile's frequency content.

#### Mitigation by Motion Shaping

- **Jerk limiting**: lengthening the acceleration ramp lowers the high-frequency content of the loading.
- **Input shaping**: a two-impulse "zero vibration" (ZV) shaper convolves the command with impulses at $t=0$ and $t=T_d/2$ (half the damped period $T_d$) with amplitudes $1/(1+K)$ and $K/(1+K)$, where $K=\exp\left(-\zeta\pi/\sqrt{1-\zeta^2}\right)$ and $\zeta$ is the damping ratio. It cancels residual vibration of a single mode when the frequency and damping are known.
- **Settling**: residual oscillation decays approximately as $e^{-\zeta\omega_nt}$, and the time to settle to within 2% of the final value is roughly $4/(\zeta\omega_n)$ for a lightly damped mode.

---

### Cyclic Loading and Fatigue

Every cycle applies a load history of accelerations and decelerations, so tooling sees millions of load cycles in service. For a part loaded at stress range $S_i$ for $n_i$ cycles, with $N_i$ the cycles to failure at that range (from the material's S-N data), the linear damage rule (Miner's rule) estimates:

$$D=\sum_i\frac{n_i}{N_i}$$

with failure expected as $D\to1$. [Inference] In practice, a design target well below 1 is used, because scatter in fatigue life and stress concentrations are large.

**Example**

A 6 s cycle, running 16 hours per day for 250 days per year, accumulates $600\times16\times250=2.4\times10^6$ cycles per year. Each cycle contains one acceleration and one deceleration pulse, so welded joints, notches, thread roots, and thin cross-sections near the flange are exposed to millions of reversals.

Emergency stops and collisions are infrequent and are normally checked against static or yield strength rather than accumulated into the fatigue spectrum. Fatigue assessment uses the repeated, programmed loads.

---

### Interface and Fastener Slip Checks

The tool-to-flange joint carries the shear and torque produced by the dynamic wrench. A friction-based (slip-critical) check compares the transmissible torque of a bolt pattern with the applied torque. With $n$ bolts of clamp force $F_p$ on a pitch radius $r_m$ and friction coefficient $\mu_s$ at the interface:

$$T_{cap}=\mu_s\,n\,F_p\,r_m$$

**Example**

Four bolts on a 50 mm pitch circle ($r_m=0.025$ m) with an effective clamp force of 5 kN per bolt (assumed after preload losses) and $\mu_s=0.15$ (assumed) give:

$$T_{cap}=0.15\times4\times5000\times0.025=75\ \text{N·m}$$

The 16.5 N·m dynamic moment from the flange-wrench example is well within this capacity as a pure torque, but combined shear, tilting moment (which reduces clamp force on one side of the pattern), and impact loads all reduce margins. Dowel pins are commonly added so shear does not depend on friction alone. Preload scatter, surface condition, and joint stiffness vary, so verify against fastener design rules and the manufacturer's tightening specification.

---

### Load Case Matrix

Define a small set of cases that bracket real operation and evaluate each by statics (or the equivalent static method), then design to the envelope.

| Load Case | Description | Terms Included |
| --- | --- | --- |
| DL1 | Programmed peak acceleration, worst direction | Weight plus $m a_{peak}$ |
| DL2 | Programmed peak deceleration | Weight plus $m a_d$ |
| DL3 | Rotating axis swing | Centripetal and tangential terms from $\omega,\alpha$ at the COG |
| DL4 | Controlled (category 1 or 2) stop | Weight plus stop deceleration from manufacturer data |
| DL5 | Brake or power-off (category 0) stop | Weight plus peak brake deceleration |
| DL6 | Part pickup or release transient | Weight plus impact or contact pulse with DAF |
| DL7 | Collision or jam | Equivalent static load from the impact estimate |
| DL8 | Fatigue spectrum | Cycle counts at the programmed load levels |

Safety factors depend on the applicable standard, material uncertainty, consequence of failure, and the risk assessment. They should be chosen by the designer from the governing requirements rather than from a fixed table.

---

### Mitigation Strategies

- **Reduce mass and overhang**: inertial force falls linearly with mass, and moment falls with the COG distance from the flange.
- **Increase stiffness**: raising $f_n$ moves tool modes away from motion-profile content and lowers DAF.
- **Shape the motion**: limit jerk, ramp accelerations, or add input shaping.
- **Add form closure** or retention features for payloads that would otherwise rely on friction under emergency stops.
- **Cushion contacts**: use compliance devices, bumpers, and soft pad materials to limit $v\sqrt{km}$ impact forces.
- **Use manufacturer stopping data** and set speed and acceleration limits so that the worst stop stays within the tool's capacity.
- **Update the payload record** (mass, COG, inertia) for each grasp state so that the controller's dynamic model matches the real load.

```mermaid
flowchart TD
    A["Define motion cycle: moves, rotations, stops"] --> B["Select profile: trapezoid, S-curve, cycloidal"]
    B --> C["Compute peak velocity, acceleration, jerk"]
    C --> D["Find COG acceleration including rotation terms"]
    D --> E["Add weight to get force and moment on tool and flange"]
    E --> F["Add stop cases: controlled and brake stop from manufacturer data"]
    F --> G["Check holding: friction, vacuum, form closure, slip and tip"]
    G --> H["Check structure: bending, DAF from f_n and ramp time"]
    H --> I["Check interfaces: bolt slip, dowels, flange limits"]
    I --> J{"All margins adequate?"}
    J -->|No| K["Redesign: reduce mass or overhang, add stiffness, shape motion, add retention"]
    K --> D
    J -->|Yes| L["Document load cases and cycle count for fatigue"]
```

---

### Python Implementation

**Example**

The code below computes motion-profile peaks, the flange wrench under translation and rotation, the dynamic grip requirement, the ramp amplification factor, and the cantilever natural frequency. Behavior may vary with NumPy version and numerical precision.

```python
import numpy as np

G = 9.81

def trapezoid_profile(D, v_max, a_max):
    """Rest-to-rest move of length D with velocity and acceleration limits.
    Returns (v_peak, a_peak, total_time, accel_time)."""
    if D >= v_max**2 / a_max:                 # cruise phase exists
        t_acc = v_max / a_max
        return v_max, a_max, D / v_max + t_acc, t_acc
    v_pk = np.sqrt(D * a_max)                 # triangular, no cruise
    t_acc = v_pk / a_max
    return v_pk, a_max, 2.0 * t_acc, t_acc

def ramp_daf(t_rise, f_n):
    """Peak amplification of an undamped single mode loaded by a force that
    ramps linearly to its final value in t_rise and then holds."""
    x = np.pi * f_n * t_rise
    return 2.0 if x == 0 else 1.0 + abs(np.sin(x)) / x

def flange_load(m, r_cg, I_cg, g_vec, a_o, alpha=None, omega=None):
    """Force (N) and moment (N*m, about the flange origin) the tool exerts on the flange.
    All vectors must be in one frame. a_o is the flange origin acceleration."""
    r = np.asarray(r_cg, float)
    a_o = np.asarray(a_o, float)
    g_vec = np.asarray(g_vec, float)
    alpha = np.zeros(3) if alpha is None else np.asarray(alpha, float)
    omega = np.zeros(3) if omega is None else np.asarray(omega, float)
    a_g = a_o + np.cross(alpha, r) + np.cross(omega, np.cross(omega, r))
    F = m * (g_vec - a_g)
    M = np.cross(r, F) - I_cg @ alpha - np.cross(omega, I_cg @ omega)
    return F, M

def grip_force_per_jaw(m, mu, n_contacts, g_vec, a_vec, jaw_normal, S=2.0):
    """Friction clamp force per jaw, in-plane load, and minimum jaw force that
    keeps both jaws loaded (assumes equal finger stiffness)."""
    f = m * (np.asarray(g_vec, float) - np.asarray(a_vec, float))
    n_hat = np.asarray(jaw_normal, float)
    n_hat = n_hat / np.linalg.norm(n_hat)
    f_n = f @ n_hat
    f_t = np.linalg.norm(f - f_n * n_hat)
    return S * f_t / (n_contacts * mu), f_t, abs(f_n) / 2.0

def cantilever_fn(E, I, L, m_tip, m_beam):
    """Natural frequency (Hz) of a cantilever with an end mass."""
    k = 3.0 * E * I / L**3
    return np.sqrt(k / (m_tip + 33.0 / 140.0 * m_beam)) / (2.0 * np.pi)

# 1) Motion profile
D, v_max, a_max = 0.8, 1.5, 6.0
v_pk, a_pk, T, t_acc = trapezoid_profile(D, v_max, a_max)
print(f"trapezoid : T = {T:.3f} s, t_acc = {t_acc:.3f} s")
print(f"same D, T : triangular a = {4*D/T**2:.2f}, cycloidal a = {2*np.pi*D/T**2:.2f} m/s^2")

# 2) Flange wrench
m = 6.0
r = [0.02, 0.0, 0.18]
I_cg = np.diag([0.04, 0.05, 0.02])
g_vec = [-G, 0.0, 0.0]                        # flange x axis points up
F, M = flange_load(m, r, I_cg, g_vec, a_o=[0, 6, 3])
print("translation only :", np.round(F, 2), np.round(M, 2))
F, M = flange_load(m, r, I_cg, g_vec, a_o=[0, 6, 3], alpha=[0, 20, 0])
print("with pitch accel :", np.round(F, 2), np.round(M, 2))

# 3) Dynamic grip
N, f_t, N_unload = grip_force_per_jaw(5.0, 0.3, 2, [0, 0, -G], [4, 3, 5], [0, 1, 0])
print(f"grip: N per jaw = {N:.1f} N, in-plane load = {f_t:.1f} N, min jaw force = {N_unload:.1f} N")

# 4) Cantilever natural frequency and ramp amplification
I_tube = (0.040**4 - 0.034**4) / 12.0
m_beam = (0.040**2 - 0.034**2) * 0.40 * 2700.0
f_n = cantilever_fn(70e9, I_tube, 0.40, 3.0, m_beam)
print(f"cantilever f_n = {f_n:.1f} Hz")
for t_r in (0.005, 0.020, 0.030, 0.050):
    print(f"t_rise = {t_r*1000:4.0f} ms  DAF = {ramp_daf(t_r, 52.2):.2f}")
```

**Output** (representative, rounded; numpy print formatting may differ slightly)



```
trapezoid : T = 0.783 s, t_acc = 0.250 s
same D, T : triangular a = 5.22, cycloidal a = 8.19 m/s^2
translation only : [-58.86 -36.   -18.  ] [  6.48 -10.23  -0.72]
with pitch accel : [-80.46 -36.   -15.6 ] [  6.48 -15.17  -0.72]
grip: N per jaw = 255.7 N, in-plane load = 76.7 N, min jaw force = 7.5 N
cantilever f_n = 52.2 Hz
t_rise =    5 ms  DAF = 1.89
t_rise =   20 ms  DAF = 1.04
t_rise =   30 ms  DAF = 1.20
t_rise =   50 ms  DAF = 1.11
```

All vectors passed to `flange_load` must share one frame, and the gravity vector must be expressed in that same frame, which changes as the tool reorients.

---

### Common Pitfalls

- Sizing grip force from static weight only, with no allowance for acceleration or for the stopping deceleration.
- Using the programmed acceleration for strength checks when the emergency-stop deceleration is larger.
- Treating the load as an average or RMS acceleration instead of the peak.
- Taking the tool-tip acceleration as the COG acceleration, or ignoring the centripetal and tangential terms of the wrist rotation.
- Mixing coordinate frames, or using a gravity vector that was not rotated into the flange frame.
- Sign errors between the force the robot applies to the tool and the load the tool applies to the flange.
- Applying inertial loads only along one axis when the worst case is a combination of vertical and lateral accelerations.
- Applying a friction coefficient from a table without allowing for oil, dust, wear, or coatings.
- Ignoring dynamic amplification for loads that rise faster than the tool's natural period.
- Forgetting that the payload mass, COG, and inertia differ between the empty and loaded tool.
- Neglecting the fatigue effect of millions of low-amplitude acceleration cycles.
- Relying on friction at the flange joint alone to carry shear without dowel pins or a slip check.

---

### Verification Checklist

1. Is the acceleration for each load case the **peak** from the motion profile, the rotation terms, and the stop data?
2. Are the stop categories and their manufacturer stopping data included as separate load cases?
3. Are all vectors in a single frame, with gravity expressed in that frame?
4. Is the flange wrench inside the robot's payload, COG-distance, and wrist moment limits for every case?
5. Does each friction contact stay inside its friction cone, and do both jaws remain loaded?
6. Is the natural frequency of each projecting member known, and is the DAF estimated for the fastest credible load ramp?
7. Do the interface bolts and dowels satisfy slip and strength checks with the dynamic wrench?
8. Has the fatigue cycle count been estimated and compared with the S-N data?
9. Does the payload record in the controller match each grasp state?

---

### Conclusion

Dynamic loads from acceleration and deceleration turn a tool's mass and geometry into forces that exceed its static weight, and they act in changing directions. The essential steps are to determine the peak accelerations from the motion profile, rotation, and stop behavior, apply d'Alembert's principle to obtain equivalent static loads at the COG, and then check grip, structure, interfaces, and fatigue. Short, sharp loading and brake stops are the cases most often underestimated. Smooth motion profiles, a stiff and light tool, form-closed holding, and compliant contacts reduce the loads or the amplification, and manufacturer stopping data should replace assumed decelerations whenever it is available.

**Related Topics**

- Statics and free body analysis of tooling loads
- Center of gravity and mass property estimation
- Moments of inertia and payload identification
- Vibration modes and natural frequency of cantilevered tooling
- Fatigue analysis of cyclically loaded tooling
- Collision detection, protective stops, and stopping distance verification
- Compliance devices and overload protection for end-effectors
- Gripper force-closure design and vacuum cup sizing
- Input shaping and trajectory smoothing for vibration control