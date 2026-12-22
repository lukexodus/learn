## Rack and pinion and linkage based gripper kinematics


Mechanical grippers convert actuator motion (a rotary motor, a pneumatic piston, a rotary vane) into synchronized jaw motion. Two families of geometry dominate this conversion:

- **Rack and pinion**: a toothed rack on each jaw (or on a piston) meshes with a rotating pinion or gear sector. The ratio between rotation and jaw travel is fixed by the pitch radius, so the transmission ratio is **constant**.
- **Linkage**: rigid links joined by revolute pins (and sometimes sliders) transmit motion. The transmission ratio **varies with configuration**. This is a strength (force amplification, toggle locking, tailored stroke) and a weakness (nonlinear force, arc-shaped jaw paths, sensitivity to tolerances).

This reference covers position, velocity, force, stiffness, and error analysis for both families in parallel-jaw and angular (pivoting-jaw) grippers.

### Scope, Terminology, and Notation

| Symbol | Meaning |
| --- | --- |
| $m$, $z$ | Gear module (mm) and number of teeth |
| $r_p = mz/2$ | Pinion pitch radius |
| $\alpha_n$ | Normal pressure angle of the gear teeth (20° in the common ISO 53 profile) |
| $\theta$ | Pinion, crank, or jaw-lever angle |
| $x_j$ | Jaw linear displacement |
| $F_j$ | Grip force per jaw, normal to the jaw face |
| $F_p$ | Piston (actuator) force |
| $T$ | Actuator or pinion torque |
| $\eta$ | Overall mechanical efficiency of the stage (0 to 1) |
| $J$ | Kinematic Jacobian: jaw displacement per unit actuator displacement, $J=dx_j/dq$ |
| $L_f$ | Finger length from pivot to contact point (angular grippers) |
| $\mu$, $\varphi=\arctan\mu$ | Coulomb friction coefficient and friction angle |

**Refresher (toggle lever):** A toggle lever is a knee-joint of two links driven near collinearity. Its force amplification grows as $1/(2\tan\beta)$, where $\beta$ is the angle between each link and the line of output motion, and its output speed falls toward zero at the dead-center position.

### Kinematic Foundations

#### Degrees of Freedom

For a planar mechanism with $N$ links (ground included), $J_1$ lower pairs (revolute or prismatic, 1 DOF each) and $J_2$ higher pairs (gear mesh, cam contact, 2 DOF each), the Gruebler-Kutzbach criterion gives:

$$M = 3(N-1) - 2J_1 - J_2$$

A single-actuator gripper needs $M=1$. Examples:

- Parallelogram jaw linkage on one side: $N=4$, $J_1=4$, so $M=3\cdot3-8=1$.
- Pinion between two racks: ground, pinion, two racks give $N=4$. Joints are one revolute (pinion), two prismatic (racks to ground), and two gear contacts ($J_2=2$), so $M=9-6-2=1$.

A mechanism with $M>1$ is under-constrained and needs extra constraints (such as a synchronizing gear) or has uncontrolled motion. Over-constrained designs (for example, two independently driven jaws plus a rigid synchronizer) can bind under tolerance error.

#### Transmission Ratio and Virtual Work

With $q$ the actuator coordinate (linear or angular) and $x_j$ the jaw coordinate, the Jacobian is $J=dx_j/dq$. For power balance with $n$ jaws and efficiency $\eta$:

$$n\,F_j\,\delta x_j = \eta\,Q\,\delta q
\quad\Rightarrow\quad
F_j=\frac{\eta\,Q}{n\,J}$$

Here $Q$ is the generalized actuator force (a force for linear $q$, a torque for angular $q$). The same $J$ governs jaw speed ($\dot x_j=J\dot q$), force ($F_j\propto 1/J$) and stiffness (below). A mechanism cannot give high force and long stroke from a short actuator stroke at once.

#### Reflected Stiffness and Inertia

If the actuator side has stiffness $k_a$ (force per actuator displacement), the stiffness seen at the jaw is:

$$k_j = \frac{k_a}{J^2}$$

Small $J$ (high force multiplication) also stiffens the jaw, in the ideal case. Backlash, pin clearance, and elastic deformation of links limit this in hardware.

For a motor with total reduction $i$ ($\theta_m=i\,\theta_p$) driving two jaws of mass $m_j$ each through a pinion of pitch radius $r_p$, the jaw inertia reflected to the motor shaft is:

$$J_{\text{refl}} = 2\,m_j\left(\frac{r_p}{i}\right)^2$$

For $m_j=0.05$ kg, $r_p=8$ mm and $i=20$ this is $1.6\times10^{-8}$ kg·m², which is typically negligible against rotor and gearbox inertia.

**Key Points**

- Every mechanism obeys $F_j\,\delta x_j\propto Q\,\delta q$. Force gain is stroke loss.
- Rack and pinion has constant $J=r_p$ (per radian). Linkages have $J(q)$ that varies with configuration.
- Singular configurations ($J\to 0$ or $J\to\infty$) are where linkages lock, amplify force strongly, or lose drive capability.
- Efficiency $\eta$ comes from gear mesh, pin friction, guide friction, and bearing losses. Its value is design-specific and should be measured.

```mermaid
flowchart TD
    G["Mechanical gripper drive kinematics"] --> R["Rack and pinion"]
    G --> L["Linkage"]
    R --> R1["Pinion between two jaw racks"]
    R --> R2["Piston rack with synchronizing pinion"]
    R --> R3["Rack driving gear-sector angular fingers"]
    L --> L1["Parallelogram four-bar jaw"]
    L --> L2["Piston-driven link pair on sliding jaws"]
    L --> L3["Slider-crank angular finger"]
    L --> L4["General four-bar with toggle"]
    L --> L5["Straight-line linkages"]
```

### Rack and Pinion Kinematics

#### Geometry and Basic Relations

For a spur pinion of module $m$ with $z$ teeth:

$$d = m\,z
\qquad
r_p=\frac{m\,z}{2}
\qquad
p=\pi m$$

where $d$ is the pitch diameter and $p$ the circular pitch (equal to the rack tooth pitch). A pinion rotation $\theta$ displaces a meshing rack by:

$$x = r_p\,\theta
\qquad
v = r_p\,\omega
\qquad
\text{travel per revolution}=\pi\,m\,z$$

Practical design notes:

- With the 20° full-depth profile, undercut starts below roughly $z\approx17$ teeth. Small gripper pinions often use profile shift (addendum modification) or accept a reduced tooth count, at the cost of a lower contact ratio.
- A small $r_p$ means high jaw force per unit torque but short jaw travel per revolution. A large $r_p$ gives fast travel and low force.
- Racks and pinions must share the same module and pressure angle.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 245" width="520" height="245" role="img" font-family="sans-serif" font-size="12">
<title>Rack and pinion parallel gripper (svg_diagram)</title>
<text x="260" y="16" text-anchor="middle" font-weight="bold" fill="currentColor">Rack and pinion parallel gripper (svg_diagram)</text>
<rect x="232" y="34" width="178" height="26" fill="currentColor" fill-opacity="0.12" stroke="currentColor" />
<line x1="232" y1="56" x2="410" y2="56" stroke="currentColor" stroke-width="5" stroke-dasharray="3 3" stroke-opacity="0.5" />
<rect x="110" y="112" width="178" height="26" fill="currentColor" fill-opacity="0.12" stroke="currentColor" />
<line x1="110" y1="116" x2="288" y2="116" stroke="currentColor" stroke-width="5" stroke-dasharray="3 3" stroke-opacity="0.5" />
<circle cx="260" cy="86" r="26" fill="currentColor" fill-opacity="0.2" stroke="currentColor" stroke-width="2" />
<circle cx="260" cy="86" r="3" fill="currentColor" />
<text x="260" y="104" text-anchor="middle" font-size="10" fill="currentColor">pinion</text>
<rect x="392" y="34" width="18" height="156" fill="currentColor" fill-opacity="0.3" stroke="currentColor" />
<rect x="110" y="112" width="18" height="78" fill="currentColor" fill-opacity="0.3" stroke="currentColor" />
<rect x="128" y="146" width="264" height="44" fill="none" stroke="currentColor" stroke-dasharray="5 3" />
<text x="260" y="172" text-anchor="middle" fill="currentColor">part</text>
<text x="226" y="90" text-anchor="end" fill="currentColor">T, ω (clockwise)</text>
<line x1="420" y1="70" x2="454" y2="70" stroke="currentColor" stroke-width="2" marker-end="url(#m1)" />
<text x="437" y="62" text-anchor="middle" fill="currentColor">v_j</text>
<line x1="100" y1="150" x2="66" y2="150" stroke="currentColor" stroke-width="2" marker-end="url(#m1)" />
<text x="83" y="142" text-anchor="middle" fill="currentColor">v_j</text>
<text x="260" y="214" text-anchor="middle" fill="currentColor">x_j = r_p θ per jaw (opposite directions); opening change = 2 r_p Δθ</text>
<text x="260" y="234" text-anchor="middle" fill="currentColor">F_j = η T / (2 r_p)</text>
</svg>

#### Pinion Between Two Jaw Racks (Parallel Gripper)

Each jaw is rigidly attached to a rack. The pinion sits between the racks, so the racks move in opposite directions at equal speed.

$$x_1=-x_2=r_p\theta
\qquad
w(\theta)=w_0+2r_p\theta$$

where $w$ is the jaw opening and $w_0$ the opening at $\theta=0$. Total opening range for a pinion sweep $\Theta$ is $2r_p\Theta$. The pinion torque is balanced by two tangential tooth forces acting at the pitch radius on opposite sides:

$$T = \frac{2F_j\,r_p}{\eta}
\quad\Rightarrow\quad
F_j=\frac{\eta\,T}{2\,r_p}$$

**Tooth load decomposition.** With tangential tooth force $F_t$ (equal to $F_j$ in the frictionless case), the normal tooth force and the radial (separating) component are:

$$F_n=\frac{F_t}{\cos\alpha_n}
\qquad
F_r=F_t\tan\alpha_n$$

For symmetric grip, the two radial components act on opposite sides of the pinion and cancel at the pinion shaft. They still push the racks into their guides, which adds guide friction. A part gripped off-center, or a jaw loaded unequally, leaves a net radial load on the pinion bearing.

#### Piston-Rack Variants for Pneumatic Grippers

Two common arrangements exist:

1. **Direct piston jaws with a synchronizing pinion.** Each jaw is a piston with an integral rack. The pinion forces equal and opposite displacement. Jaw force is $F_j=\eta\,pA$ per jaw, where $p$ is supply pressure and $A$ the piston area. The ratio is 1:1, so there is no force multiplication. The pinion carries only the synchronization load.
2. **Single piston with rack driving one or two pinions.** Piston travel $x_p$ rotates the pinion by $\theta=x_p/r_p$. The pinion then drives jaw racks or gear sectors.

#### Rack-Driven Angular Gripper

A piston rack (teeth on both flanks, or two racks) meshes with two pinions. Each pinion carries a finger of length $L_f$. The pinions rotate in opposite directions:

$$\theta_j=\frac{x_p}{r_p}
\qquad
T_j=\frac{\eta\,F_p\,r_p}{2}
\qquad
F_{\text{tip}}\approx\frac{T_j}{L_f}$$

With pivots at $\pm a$ from the center line and fingers hanging parallel to the gripper axis at $\theta_j=0$, the contact point and opening are:

$$x_c=a+L_f\sin\theta_j
\qquad
y_c=L_f\cos\theta_j
\qquad
w=2\,(a+L_f\sin\theta_j)$$

The contact point travels on an **arc**. The axial depth $y_c$ shifts by $L_f(1-\cos\theta_j)$ over the sweep, and the finger face is parallel to the center line only at one angle. Fingers should be designed for the nominal grasp angle, and the arc shift must be compensated by part support or finger shape.

#### Meshed Gear-Sector Angular Gripper

Two gear sectors with tooth numbers $z_1$, $z_2$ mesh directly, each carrying a finger. The jaw angles and torques are related by:

$$\theta_2=-\frac{z_1}{z_2}\,\theta_1
\qquad
T_2=\eta\,\frac{z_2}{z_1}\,T_1$$

With $z_1=z_2$ the fingers mirror each other exactly. The synchronization accuracy is limited by backlash.

#### Self-Centering and Synchronization

A rigid rack-pinion synchronizer forces the jaw centerline to be fixed. If a part is off-center:

- The jaw that touches first cannot move further without also moving the other jaw, so the part is pushed toward the center line.
- If the part or its support resists this shift, the force balance changes. One jaw carries the contact force while the pinion transmits the imbalance, and the tooth load rises.
- Fixtures should allow a few tenths of a millimeter of compliance, or the grip position should be controlled.

#### Backlash, Resolution, and Back-Driving

- **Backlash** $j_t$ (circumferential, at the pitch circle) lets each jaw shift by up to $j_t$ when the load direction reverses. The opening can uncertainty-shift by up to about $2j_t$. Typical small-gear backlash is on the order of 0.02 to 0.1 mm [Inference: depends on gear grade, center-distance tolerance, and wear].
- **Position resolution** with an encoder of $N_e$ counts per motor revolution and total reduction $i$ is, per jaw:

$$\Delta x=\frac{2\pi r_p}{N_e\,i}$$

- **Back-driving.** A spur rack-and-pinion stage is efficient (typically 0.90 to 0.98 per mesh [Inference]) and therefore **not self-locking**. External jaw force can back-drive the motor. Holding after power loss needs a brake, a non-back-drivable stage such as a worm drive, or a spring-applied lock.
- **Worm stage.** A worm of lead angle $\gamma$ self-locks when $\gamma\le\varphi$. Its driving efficiency is:

$$\eta_{\text{worm}}=\frac{\tan\gamma}{\tan(\gamma+\varphi)}$$

For $\gamma=5^\circ$ and $\mu=0.1$ ($\varphi=5.71^\circ$) the worm self-locks and $\eta_{\text{worm}}\approx0.46$, which shows the cost of locking.

#### Tooth Strength (Preliminary Check)

A first estimate uses the Lewis bending relation, with $b$ the face width and $Y\approx0.3$ to $0.4$ the dimensionless Lewis form factor for small tooth counts:

$$\sigma_F\approx\frac{F_t}{b\,m\,Y}$$

Final design should follow a recognized gear standard (for example ISO 6336 or AGMA 2001) with dynamic, shock, and wear factors.

**Example (parallel rack and pinion)**

A parallel gripper has module $m=1$ mm, $z=16$ teeth, pinion torque $T=500$ N·mm, $\eta=0.95$, two racks, a motor encoder of 4096 counts per revolution, and total reduction $i=20$.

1. Pitch radius: $r_p=1\times16/2=8$ mm
2. Travel per pinion revolution (each jaw): $\pi m z=50.27$ mm
3. Grip force per jaw: $F_j=0.95\times500/(2\times8)\approx29.69$ N
4. Opening change for a 180° pinion sweep: $2\times8\times\pi\approx50.27$ mm
5. Jaw resolution: $50.27/(4096\times20)\approx0.61\ \mu\text{m}$
6. Lewis check with $b=6$ mm, $Y=0.3$: $\sigma_F\approx29.69/(6\times1\times0.3)\approx16.5$ MPa

**Example (sizing from required grip force)**

Required grip force is 74 N per jaw, $r_p=8$ mm, mesh efficiency 0.95, gearbox ratio 20 with efficiency 0.85:

- Pinion torque: $T_p=2\times74\times8/0.95\approx1246$ N·mm
- Motor torque: $T_m=1246/(20\times0.85)\approx73.3$ N·mm

**Example (rack-driven angular gripper)**

Piston force $F_p=300$ N, $r_p=8$ mm, two pinions, $\eta=0.95$, finger length $L_f=40$ mm, pivot half-spacing $a=15$ mm, piston stroke 4 mm:

- Finger sweep: $\theta_j=4/8=0.5$ rad $=28.65^\circ$
- Jaw torque: $T_j=0.95\times300\times8/2=1140$ N·mm
- Tip force: $1140/40=28.5$ N
- Opening: $w=2(15+40\sin0.5)\approx68.35$ mm
- Arc effect: axial contact depth moves from 40 mm to $40\cos0.5\approx35.10$ mm, a shift of about 4.9 mm

### Linkage-Based Gripper Kinematics

#### Parallelogram Linkage Jaw

Two equal parallel links of length $L$, pivoted on the gripper base and on the jaw plate, form a parallelogram. The jaw plate stays parallel to the base throughout the motion. Its path is a **circular arc**, not a straight line.

For a link angle $\theta$ measured from the rest direction:

$$x=L\sin\theta
\qquad
y=L\,(1-\cos\theta)\approx\frac{x^2}{2L}$$

If a torque $T$ acts on the driving link, the force at the jaw plate along the link-tangent direction is $T/L$, and its component along the jaw travel axis is:

$$F_x=\frac{T\cos\theta}{L}$$

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 280" width="520" height="280" role="img" font-family="sans-serif" font-size="12">
<title>Parallelogram linkage jaw (svg_diagram)</title>
<text x="260" y="16" text-anchor="middle" font-weight="bold" fill="currentColor">Parallelogram linkage jaw (svg_diagram)</text>
<g transform="translate(80,0)">
<rect x="170" y="34" width="90" height="14" fill="currentColor" fill-opacity="0.2" stroke="currentColor" />
<text x="215" y="30" text-anchor="middle" fill="currentColor">base</text>
<line x1="180" y1="50" x2="180" y2="150" stroke="currentColor" stroke-width="3" stroke-dasharray="5 4" stroke-opacity="0.5" />
<line x1="250" y1="50" x2="250" y2="150" stroke="currentColor" stroke-width="3" stroke-dasharray="5 4" stroke-opacity="0.5" />
<line x1="180" y1="150" x2="250" y2="150" stroke="currentColor" stroke-width="3" stroke-dasharray="5 4" stroke-opacity="0.5" />
<line x1="250" y1="150" x2="250" y2="210" stroke="currentColor" stroke-width="6" stroke-dasharray="5 4" stroke-opacity="0.4" />
<line x1="180" y1="50" x2="230" y2="136.6" stroke="currentColor" stroke-width="4" />
<line x1="250" y1="50" x2="300" y2="136.6" stroke="currentColor" stroke-width="4" />
<line x1="230" y1="136.6" x2="300" y2="136.6" stroke="currentColor" stroke-width="5" />
<line x1="300" y1="136.6" x2="300" y2="196.6" stroke="currentColor" stroke-width="8" stroke-opacity="0.35" />
<circle cx="180" cy="50" r="4" fill="currentColor" />
<circle cx="250" cy="50" r="4" fill="currentColor" />
<circle cx="230" cy="136.6" r="4" fill="currentColor" />
<circle cx="300" cy="136.6" r="4" fill="currentColor" />
<path d="M 250 80 A 30 30 0 0 0 265 76" fill="none" stroke="currentColor" />
<text x="254" y="94" fill="currentColor">θ</text>
<text x="246" y="104" text-anchor="end" fill="currentColor">L</text>
<text x="308" y="182" fill="currentColor">finger</text>
<line x1="250" y1="210" x2="250" y2="226" stroke="currentColor" stroke-dasharray="2 2" />
<line x1="300" y1="196.6" x2="300" y2="226" stroke="currentColor" stroke-dasharray="2 2" />
<line x1="250" y1="222" x2="300" y2="222" stroke="currentColor" marker-start="url(#m3)" marker-end="url(#m3)" />
<text x="275" y="242" text-anchor="middle" fill="currentColor">x = L sin θ</text>
<line x1="300" y1="136.6" x2="324" y2="136.6" stroke="currentColor" stroke-dasharray="2 2" />
<line x1="250" y1="150" x2="324" y2="150" stroke="currentColor" stroke-dasharray="2 2" />
<line x1="320" y1="136.6" x2="320" y2="150" stroke="currentColor" marker-start="url(#m3)" marker-end="url(#m3)" />
<text x="330" y="147" fill="currentColor">y = L(1 − cos θ)</text>
</g>
<text x="260" y="268" text-anchor="middle" fill="currentColor">Jaw plate stays parallel to the base; the pad path is an arc (dashed = closed, solid = open)</text>
</svg>

**Example**

With $L=40$ mm and a required lateral jaw travel $x=10$ mm: $\theta=\arcsin(10/40)=14.48^\circ$ and the pad rises $y=40(1-\cos14.48^\circ)\approx1.27$ mm. Part height tolerance, finger shape, or a compliant pad must absorb that rise. With a drive torque $T=400$ N·mm, $F_x=400\cos14.48^\circ/40\approx9.68$ N.

Straight-line alternatives exist (see below), at the cost of more links and more pin joints.

#### Piston-Driven Link Pair on Sliding Jaws

A piston pin at height $h$ above the jaw axis connects through two links of length $l$ to two jaw sliders on a linear guide. The jaw pin position and link angle $\gamma$ (angle between each link and the jaw axis) satisfy:

$$x_j=\sqrt{l^2-h^2}
\qquad
\tan\gamma=\frac{h}{x_j}$$

Differentiating $x_j^2+h^2=l^2$ gives the velocity ratio $\dot x_j=-\tan\gamma\,\dot h$, and virtual work with two jaws gives:

$$F_j=\frac{\eta\,F_p}{2\tan\gamma}=\frac{\eta\,F_p\,x_j}{2\,h}$$

This is the toggle-lever relation with the link angle measured from the jaw axis. As $h\to0$ the links become collinear with the jaw axis, force rises steeply, and jaw speed falls toward zero. In this layout the high-force end is the **fully extended** end, which suits expanding (internal) gripping. External-grip toggles use the mirrored arrangement, with fixed anchors outside the jaws, so that the high-force region occurs at the closed end.

**Example**

$l=30$ mm, $h=6$ mm, $F_p=300$ N, $\eta=1$ (ideal):

- $x_j=\sqrt{900-36}=29.39$ mm
- $F_j=300\times29.39/(2\times6)\approx734.8$ N

Because $F_j\propto1/h$, a 0.1 mm error in $h$ near $h=6$ mm changes force by about 1.7%. Near $h=0.5$ mm the same error changes force by about 20%. Force sensitivity grows rapidly near dead center.

#### Slider-Crank Angular Finger

A piston (slider) travels along the gripper axis. A connecting link of length $l$ joins the piston pin to a pin on the finger lever at radius $r$ from the finger pivot. Let $\theta$ be the lever angle from the piston axis (in-line, zero offset). The link angle $\psi$ and piston position are:

$$\sin\psi=\frac{r}{l}\sin\theta
\qquad
x_p=r\cos\theta+\sqrt{l^2-r^2\sin^2\theta}$$

By virtual work, the finger torque from piston force $F_p$ (for the share of the piston driving this finger) is:

$$T_j=\eta\,F_p\,r\,\frac{\sin(\theta+\psi)}{\cos\psi}
=\eta\,F_p\,r\sin\theta\left[1+\frac{r\cos\theta}{\sqrt{l^2-r^2\sin^2\theta}}\right]$$

The factor $\sin(\theta+\psi)$ is the sine of the angle between the crank and the link, called the **transmission angle**. It is largest near 90° and falls to zero when the link and lever become collinear. Torque is zero at $\theta=0$ and $\theta=180^\circ$. Those dead points are positions where the piston cannot move the finger.

**Example**

$r=15$ mm, $l=35$ mm, $F_p=150$ N per finger, $\eta=1$:

- Piston position at $\theta=0$: $x_p=15+35=50$ mm
- Piston position at $\theta=60^\circ$: $x_p=7.5+32.5=40$ mm, so 10 mm of piston travel sweeps the finger through 60°
- Link angle: $\psi=\arcsin(0.3712)=21.79^\circ$
- Finger torque: $T_j=150\times15\times\sin60^\circ\times(1+7.5/32.5)\approx2398$ N·mm

Torque can exceed $F_p\,r$ because the link axial force is $F_p/\cos\psi$.

#### General Four-Bar Gripper Linkage

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 300" width="520" height="300" role="img" font-family="sans-serif" font-size="12">
<title>Four-bar gripper linkage (svg_diagram)</title>
<text x="260" y="16" text-anchor="middle" font-weight="bold" fill="currentColor">Four-bar gripper linkage (svg_diagram)</text>
<line x1="100" y1="225" x2="276" y2="225" stroke="currentColor" stroke-dasharray="4 3" />
<polygon points="100,225 92,240 108,240" fill="currentColor" fill-opacity="0.2" stroke="currentColor" />
<polygon points="276,225 268,240 284,240" fill="currentColor" fill-opacity="0.2" stroke="currentColor" />
<line x1="84" y1="240" x2="116" y2="240" stroke="currentColor" />
<line x1="260" y1="240" x2="292" y2="240" stroke="currentColor" />
<line x1="100" y1="225" x2="148" y2="161" stroke="currentColor" stroke-width="5" />
<line x1="148" y1="161" x2="340" y2="105" stroke="currentColor" stroke-width="5" />
<line x1="276" y1="225" x2="340" y2="105" stroke="currentColor" stroke-width="5" />
<line x1="340" y1="105" x2="372" y2="45" stroke="currentColor" stroke-width="8" stroke-opacity="0.4" />
<circle cx="100" cy="225" r="5" fill="currentColor" />
<circle cx="276" cy="225" r="5" fill="currentColor" />
<circle cx="148" cy="161" r="5" fill="currentColor" />
<circle cx="340" cy="105" r="5" fill="currentColor" />
<path d="M 128 225 A 28 28 0 0 0 116.8 202.6" fill="none" stroke="currentColor" />
<path d="M 304 225 A 28 28 0 0 0 289.2 200.3" fill="none" stroke="currentColor" />
<text x="136" y="208" fill="currentColor">θ2</text>
<text x="312" y="206" fill="currentColor">θ4</text>
<text x="88" y="222" text-anchor="end" fill="currentColor">O2</text>
<text x="296" y="222" fill="currentColor">O4</text>
<text x="138" y="154" text-anchor="end" fill="currentColor">A</text>
<text x="350" y="102" fill="currentColor">B</text>
<text x="110" y="190" text-anchor="end" fill="currentColor">a = 10 (input)</text>
<text x="236" y="116" text-anchor="middle" fill="currentColor">b = 25 (coupler)</text>
<text x="318" y="172" fill="currentColor">c = 17 (output)</text>
<text x="380" y="50" fill="currentColor">finger</text>
<text x="188" y="258" text-anchor="middle" fill="currentColor">g = 22 (ground)</text>
<text x="260" y="278" text-anchor="middle" fill="currentColor">T4 / T2 = η c sin(θ3 − θ4) / (a sin(θ3 − θ2))</text>
<text x="260" y="294" text-anchor="middle" fill="currentColor">toggle: sin(θ3 − θ2) → 0 (large force); lock: sin(θ3 − θ4) → 0</text>
</svg>

**Notation.** Ground link $g$ (distance between pivots $O_2$ and $O_4$), input link $a$ at angle $\theta_2$, coupler $b$ at angle $\theta_3$, output link $c$ at angle $\theta_4$, all angles measured from the ground line. The output link carries the finger.

**Position (loop closure).** The vector loop $a\,e^{i\theta_2}+b\,e^{i\theta_3}=g+c\,e^{i\theta_4}$ gives the Freudenstein equation:

$$K_1\cos\theta_4-K_2\cos\theta_2+K_3=\cos(\theta_2-\theta_4)$$



$$K_1=\frac{g}{a}
\qquad
K_2=\frac{g}{c}
\qquad
K_3=\frac{g^2+a^2+c^2-b^2}{2ac}$$

For computation, the geometric solution is convenient. With $A=(a\cos\theta_2,\,a\sin\theta_2)$ and $D$ the distance from $O_4=(g,0)$ to $A$:

$$D=\sqrt{(a\cos\theta_2-g)^2+(a\sin\theta_2)^2}$$



$$\theta_4=\operatorname{atan2}(a\sin\theta_2,\;a\cos\theta_2-g)\;\pm\;\arccos\!\left(\frac{c^2+D^2-b^2}{2cD}\right)$$

The $\pm$ sign selects the **assembly mode** (branch). A real solution exists only when the arccos argument lies in $[-1,1]$. Once $\theta_4$ is known, $\theta_3=\operatorname{atan2}(B_y-A_y,\,B_x-A_x)$ with $B=(g+c\cos\theta_4,\,c\sin\theta_4)$.

**Velocity ratio.** Differentiating the loop equation gives:

$$\frac{\omega_4}{\omega_2}=\frac{a\,\sin(\theta_3-\theta_2)}{c\,\sin(\theta_3-\theta_4)}$$

The same ratio follows from the instantaneous center $I_{24}$ of links 2 and 4: $\left|\omega_4/\omega_2\right|=\overline{O_2I_{24}}/\overline{O_4I_{24}}$.

**Torque ratio.** From power balance $\eta\,T_2\,\omega_2=T_4\,\omega_4$:

$$\frac{T_4}{T_2}=\eta\,\frac{c\,\sin(\theta_3-\theta_4)}{a\,\sin(\theta_3-\theta_2)}$$

The two singularities have opposite meanings:

| Condition | Meaning | Effect |
| --- | --- | --- |
| $\sin(\theta_3-\theta_2)\to0$ | Input link and coupler collinear | Output torque per input torque tends to infinity (**toggle** amplification), output speed tends to zero |
| $\sin(\theta_3-\theta_4)\to0$ | Coupler and output link collinear (transmission angle 0° or 180°) | Input cannot drive the output (dead point); a load on the output cannot back-drive the input except at very high input torque (**lock position**) |

A widely used guideline keeps the **transmission angle** $\mu_t=\left\lvert\theta_3-\theta_4\right\rvert$ roughly between 40° and 140° over the working range for driven motion. Locking designs deliberately violate this at the end of travel, with a hard stop.

**Grashof criterion.** With shortest link $s$, longest $l$, and the other two $p$, $q$, the linkage has a link that can rotate fully if $s+l\le p+q$. The type then depends on which link is shortest: shortest = input or output gives a crank-rocker, shortest = ground gives a double-crank, shortest = coupler gives a double-rocker. Otherwise the linkage is non-Grashof (all links rock). Gripper linkages usually operate over a limited angular range, so full-rotation capability is not required, but the criterion indicates whether the input can reach the toggle position without passing a singularity.

**Example (four-bar)**

Links: $g=22$, $a=10$, $b=25$, $c=17$ (mm), input angle $\theta_2=\operatorname{atan2}(8,6)=53.13^\circ$, so $A=(6,8)$, with efficiency $\eta=0.9$.

1. $O_4\to A=(-16,8)$, $D=\sqrt{320}=17.89$ mm
2. $\arccos\!\big((289+320-625)/(2\cdot17\cdot17.89)\big)=91.51^\circ$
3. $\theta_4=153.43^\circ-91.51^\circ=61.93^\circ$, giving $B=(30,15)$, and $\theta_3=\operatorname{atan2}(7,24)=16.26^\circ$
4. $\omega_4/\omega_2=\dfrac{10\sin(-36.87^\circ)}{17\sin(-45.67^\circ)}\approx0.4934$
5. $T_4/T_2=0.9/0.4934\approx1.824$; with $T_2=500$ N·mm the output torque is about 912 N·mm
6. Transmission angle: $45.67^\circ$ (acceptable, near the lower guideline)
7. Grashof check: $10+25=35\le22+17=39$, shortest link is the input, so the linkage is a crank-rocker

**Design implication.** To raise force at the grip position, adjust link lengths so that $\theta_3-\theta_2$ approaches 0° or 180° at the end of the closing stroke (toggle), keeping $\mu_t$ adequate along the approach, and add a hard stop at or just past the toggle if power-loss holding is required.

#### Straight-Line and Pseudo-Parallel Linkages

If the arc error of a parallelogram linkage is unacceptable, options are:

- **Approximate straight-line four-bars** (Watt, Chebyshev, and Hoeken mechanisms), where a coupler point follows a nearly straight path over part of its cycle. Exact proportions are available in the mechanism-design literature. Their straight segment is only approximate, and the straightness error should be computed for the chosen proportions.
- **Slider-guided jaws** driven by link pairs (previous sections), where a prismatic guide enforces straight motion and the linkage only transmits force.
- **Cross-roller or T-slot guides** driven by a rack or link, which give pure translation at the cost of guide friction and size.

#### Pin Friction and Clearance in Linkages

Pin friction reduces effective force, and the reduction grows near toggle because pin loads are high relative to the output. A first-order treatment uses the friction circle: each pin of radius $r_p$ with friction coefficient $\mu_p$ displaces the line of action of the transmitted force by about $\mu_p r_p$, which acts like an increase in the toggle angle. Pin clearances add backlash that is amplified by the linkage geometry. Hardened pins and bushings or needle bearings reduce both effects.

### Comparison of Rack-and-Pinion and Linkage Drives

| Property | Pinion between two racks | Rack-driven angular fingers | Parallelogram linkage | Piston-driven link pair | Slider-crank angular finger | Toggle four-bar |
| --- | --- | --- | --- | --- | --- | --- |
| Transmission ratio | Constant | Constant | Varies as $\cos\theta$ | Varies as $\tan\gamma$ | Varies with $\sin(\theta+\psi)$ | Varies strongly, singular at toggle |
| Force vs. stroke | Constant | Constant torque, tip force $\propto1/L_f$ | Slowly varying | Rises steeply near collinear links | Peaks near 90° transmission angle | Large near toggle |
| Jaw path | Straight | Arc | Arc (pad stays parallel) | Straight (slider guide) | Arc | Arc |
| Self-centering | Yes (rigid) | Yes | Yes if mirrored | Yes if symmetric | Yes if mirrored | Yes if mirrored |
| Self-locking | No (needs brake or worm stage) | No | No | Only with over-center stop | Only at a dead point | Yes with over-center stop |
| Backlash source | Tooth backlash | Tooth backlash | Pin clearance | Pin clearance and guide | Pin clearance | Pin clearance |
| Main design limit | Tooth strength, backlash | Tooth strength, arc shift | Arc error | Force sensitivity near collinear | Transmission angle | Tolerance sensitivity |

### Error, Tolerance, and Stiffness Analysis

**First-order tolerance propagation.** For a jaw position $x$ that depends on parameters $p_i$ (link lengths, pivot positions, pin clearances, gear center distance):

$$\delta x\approx\sum_i\frac{\partial x}{\partial p_i}\,\delta p_i$$

Worst-case stack-up adds absolute values. A statistical (root-sum-square) estimate is less conservative. Near toggle positions, **force** sensitivity is much larger than position sensitivity, as the $h$-error example above shows.

**Stiffness.** The jaw stiffness $k_j=k_a/J^2$ is limited by the weakest compliant element: gear tooth, pin, link, or housing. In rack-and-pinion drives, tooth and shaft compliance plus backlash dominate. In linkages, link bending and pin clearance dominate.

**Dynamic considerations.** Constant-$J$ drives give predictable acceleration and speed. Linkages slow down near toggle, which gives a soft approach to the part but a lower effective speed at the end of travel.

### Design Workflow

```mermaid
flowchart LR
    A["Specify jaw stroke, grip force, speed, holding behavior"] --> B["Select topology"]
    B --> C["Write position equations"]
    C --> D["Differentiate: Jacobian and velocity ratio"]
    D --> E["Force by virtual work with efficiency"]
    E --> F{"Stroke, force, transmission angle acceptable?"}
    F -->|"No"| B
    F -->|"Yes"| G["Check backlash, tolerance stack, stiffness"]
    G --> H["Prototype and measure force vs. stroke"]
```

**Procedure**

1. Compute the required grip force and the stroke range from part size variation.
2. Pick a topology. Constant force and wide part-size range favor rack and pinion. High force at a fixed part size, or power-loss holding, favors a toggle linkage. Compact angular motion favors slider-crank or four-bar.
3. Write the position equations and differentiate to get $J(q)$.
4. Check force with efficiency at the worst-case configuration and the worst-case friction.
5. Check the transmission angle and avoid unintended singularities in the working range.
6. Evaluate arc error, backlash, and tolerance sensitivity at the grasp position.
7. Verify tooth, pin, and link strength at the highest load, which for linkages is near toggle.

### Python Kinematics Calculator

**Example**

```python
import math

def rack_pinion(m, z, T, eta, n_racks=2, enc_counts=4096, ratio=20):
    r_p = m * z / 2
    travel_rev = 2 * math.pi * r_p                  # jaw travel per pinion revolution
    F_j = eta * T / (n_racks * r_p)
    res_um = travel_rev / (enc_counts * ratio) * 1000
    return r_p, travel_rev, F_j, res_um

def pinion_sizing(F_g, r_p, n, eta_mesh, ratio, eta_gb):
    T_p = n * F_g * r_p / eta_mesh
    return T_p, T_p / (ratio * eta_gb)

def angular_rack(F_p, r_p, n, eta, L_f, a, x_p):
    th = x_p / r_p
    T_j = eta * F_p * r_p / n
    width = 2 * (a + L_f * math.sin(th))
    return math.degrees(th), T_j, T_j / L_f, width, L_f * math.cos(th)

def parallelogram(L, x_lat, T):
    th = math.asin(x_lat / L)
    return math.degrees(th), L * (1 - math.cos(th)), T * math.cos(th) / L

def link_pair(l, h, F_p, eta=1.0):
    x_j = math.sqrt(l * l - h * h)
    return x_j, eta * F_p * x_j / (2 * h)

def slider_crank(r, l, th_deg, F_p, eta=1.0):
    th = math.radians(th_deg)
    root = math.sqrt(l * l - (r * math.sin(th)) ** 2)
    x_p = r * math.cos(th) + root
    psi = math.asin(r * math.sin(th) / l)
    T = eta * F_p * r * math.sin(th) * (1 + r * math.cos(th) / root)
    return x_p, math.degrees(psi), T

def fourbar_solve(g, a, b, c, th2_deg, branch=-1):
    th2 = math.radians(th2_deg)
    Ax, Ay = a * math.cos(th2), a * math.sin(th2)
    dx, dy = Ax - g, Ay
    D = math.hypot(dx, dy)
    cosd = (c * c + D * D - b * b) / (2 * c * D)
    if abs(cosd) > 1:
        raise ValueError("Linkage cannot assemble at this input angle")
    th4 = math.atan2(dy, dx) + branch * math.acos(cosd)
    Bx, By = g + c * math.cos(th4), c * math.sin(th4)
    th3 = math.atan2(By - Ay, Bx - Ax)
    return th2, th3, th4

def fourbar_ratios(a, c, th2, th3, th4, eta=1.0):
    w4_w2 = a * math.sin(th3 - th2) / (c * math.sin(th3 - th4))
    return w4_w2, eta / w4_w2, math.degrees(abs(th3 - th4))

def grashof_type(g, a, b, c):
    links = {"ground": g, "input": a, "coupler": b, "output": c}
    shortest = min(links, key=links.get)
    v = sorted(links.values())
    if v[0] + v[3] > v[1] + v[2]:
        return "non-Grashof (triple-rocker)"
    return {"ground": "double-crank", "input": "crank-rocker",
            "output": "crank-rocker", "coupler": "double-rocker"}[shortest]

if __name__ == "__main__":
    r_p, trav, F_j, res = rack_pinion(1.0, 16, 500, 0.95)
    print(f"RACK   r_p={r_p:.2f} mm  travel/rev={trav:.2f} mm  F_j={F_j:.2f} N  res={res:.3f} um")

    T_p, T_m = pinion_sizing(74, 8, 2, 0.95, 20, 0.85)
    print(f"SIZING T_pinion={T_p:.1f} N.mm  T_motor={T_m:.1f} N.mm")

    th, T_j, F_t, w, y = angular_rack(300, 8, 2, 0.95, 40, 15, 4)
    print(f"ANG-RP theta={th:.2f} deg  T_j={T_j:.1f} N.mm  F_tip={F_t:.1f} N  width={w:.2f} mm  axial={y:.2f} mm")

    th, rise, Fx = parallelogram(40, 10, 400)
    print(f"PARAL  theta={th:.2f} deg  rise={rise:.2f} mm  F_x={Fx:.2f} N")

    x_j, F = link_pair(30, 6, 300)
    print(f"LINK2  x_j={x_j:.2f} mm  F_j={F:.1f} N")

    x0, _, _ = slider_crank(15, 35, 0, 150)
    x60, psi, T = slider_crank(15, 35, 60, 150)
    print(f"SLIDER x_p(0)={x0:.2f} mm  x_p(60)={x60:.2f} mm  psi={psi:.2f} deg  T={T:.1f} N.mm")

    th2, th3, th4 = fourbar_solve(22, 10, 25, 17, math.degrees(math.atan2(8, 6)))
    w, tr, mu_t = fourbar_ratios(10, 17, th2, th3, th4, eta=0.9)
    print(f"4BAR   th3={math.degrees(th3):.2f} th4={math.degrees(th4):.2f}  "
          f"w4/w2={w:.4f}  T4/T2={tr:.3f}  trans={mu_t:.2f} deg  type={grashof_type(22, 10, 25, 17)}")
```

**Output**

Expected values, rounded (minor formatting differences are possible):

```text
RACK   r_p=8.00 mm  travel/rev=50.27 mm  F_j=29.69 N  res=0.614 um
SIZING T_pinion=1246.3 N.mm  T_motor=73.3 N.mm
ANG-RP theta=28.65 deg  T_j=1140.0 N.mm  F_tip=28.5 N  width=68.35 mm  axial=35.10 mm
PARAL  theta=14.48 deg  rise=1.27 mm  F_x=9.68 N
LINK2  x_j=29.39 mm  F_j=734.8 N
SLIDER x_p(0)=50.00 mm  x_p(60)=40.00 mm  psi=21.79 deg  T=2398.2 N.mm
4BAR   th3=16.26 th4=61.93  w4/w2=0.4934  T4/T2=1.824  trans=45.67 deg  type=crank-rocker
```

### Common Failure Modes and Mitigation

| Failure mode | Typical cause | Mitigation |
| --- | --- | --- |
| Jaw position drift or poor repeatability | Tooth backlash, pin clearance, wear | Preload (split or spring-loaded pinion), tighter fits, replace worn parts |
| Part shifts or slips on power loss | Rack and pinion back-drives; linkage not over-center | Brake, worm stage, over-center stop, spring-applied lock |
| Grip force too low or inconsistent | Friction not accounted for, lubrication loss, drive near singular angle | Size with $\eta$ from measurement, maintain lubrication, keep $\mu_t$ adequate |
| Sudden force spike on small part-size change | Operating near toggle ($J\to0$) | Compliant finger or spring-loaded jaw, force limiter, position control |
| Tooth breakage or pitting | Overload, shock at stroke end, undersized module | Check tooth strength, add end dampers, use harder teeth or larger module |
| Linkage binding or jamming | Transmission angle too small, manufacturing error | Redesign link proportions, check assembly modes, add clearance |
| Wrong assembly mode (flip) | Branch change at a singular position | Hard stops that prevent passing the singular configuration |
| Contact marks or misalignment on part | Arc motion of fingers | Account for arc shift, adjust finger geometry or part support |
| Pin wear or fracture near toggle | High pin load at small toggle angle | Check pin shear and bearing stress at the highest load, use hardened pins and bushings |

### Testing and Verification

1. **Kinematic verification.** Measure jaw position against actuator input (encoder, linear scale) across the full stroke and compare with the model. Differences reveal backlash, link-length error, or wrong assembly.
2. **Force versus stroke.** Place a load cell between the jaws and record grip force against jaw position at fixed input torque or pressure. Compare with $F_j=\eta Q/(nJ)$ to extract the real $\eta$.
3. **Back-drive test.** Remove the actuator drive and apply external jaw load to determine whether the drive back-drives or holds.
4. **Repeatability.** Repeat grasps on a reference part, measuring jaw position at contact and force at contact.
5. **Endurance.** Cycle at rated load while tracking backlash, force, and temperature. Gear wear and pin wear change both.
6. **Standards.** Characterization of robot grippers for object handling is covered by ISO 14539, and gear tooth data and strength methods by ISO 53, ISO 54, and ISO 6336. Verify the current editions for a given application.

**Conclusion**

Rack-and-pinion and linkage drives convert actuator motion into jaw motion with different trade-offs. Rack and pinion gives a constant transmission ratio, straight jaw paths in parallel designs, rigid synchronization, and predictable force, at the cost of backlash and no inherent holding. Linkages give variable force, toggle amplification, over-center locking, and compact packaging, at the cost of nonlinear behavior, arc-shaped jaw paths, and sensitivity to link-length, pin-clearance, and toggle-angle tolerances. A sound design starts from the Jacobian $J(q)$, checks force with measured efficiency at the worst-case configuration, keeps the transmission angle in range (or deliberately locks at the end of travel), and validates the result by measuring force versus stroke on a prototype.

**Related Topics**

- Wedge hook, cam, toggle, and scotch yoke jaw drives
- Gear and worm stages for non-back-drivable electric grippers
- Jaw guide systems (linear guides, T-slot, dovetail, cross-roller) and moment capacity
- Finger design, compliance, and force-limiting elements
- Kinematic synthesis of four-bar and six-bar gripper linkages
- Gear tooth strength and wear calculation (ISO 6336, AGMA)
- Backlash compensation: split pinions, preload, and spring-loaded racks
- Underactuated and adaptive linkage fingers
- Grip force sensing and encoder-based position feedback